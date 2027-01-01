Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62A57606A31F
	for <linux-mediatek@archiver.kernel.org>; Fri,  1 Jan 2027 22:07:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FaahH9/g;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=dJL5usC5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=TYBhMz3J8GON6b+dto2+vgPdyKk4//U2HAP5x7A2giA=; b=FaahH9/gMyUMxf7tV650FAe4Hh
	X87wElAcAOVtw1GyPWP/wM03gMQvrB/1I1uas6SPrmLs3I1OnS7a48rTrVWR9CcyGLmfXiXJsE4/i
	32crUMBM0O2iMYDF0uXfXr5bzQV8Tc/mGFW1YrvGuJwFdCK1wHCfSyfVH9LU4IoCo4fEFrYP6PxP2
	ZemmdSXDuMe3hByzEIXPVugsoiV28VaeaavntE7m8P0BLqaZ+FLiaftseXfqL5Nm8UJy68O4o/oFv
	NZI98HtFCoPF4rEufrCIhF9EPlXgO7Lp0aW870Mqnnt5Sad+i6v9ChX2ITLZ4Slh9jjHolAnh73eh
	3FltLU7Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjkmN-00000001vJX-0ZRu;
	Fri, 01 Jan 2027 22:07:19 +0000
Received: from mx3.molgen.mpg.de ([141.14.17.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjkmJ-00000001vId-3eHa;
	Fri, 01 Jan 2027 22:07:17 +0000
Received: from abreu.speedport.ip (p57bd9057.dip0.t-ipconnect.de [87.189.144.87])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id B18234C442F933;
	Fri, 01 Jan 2027 23:06:15 +0100 (CET)
From: Paul Menzel <pmenzel@molgen.mpg.de>
To: Chun-Kuang Hu <chunkuang.hu@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Dafna Hirschfeld <dafna.hirschfeld@collabora.com>,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Paul Menzel <pmenzel@molgen.mpg.de>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Ryan Brue <ryanbrue.dev@gmail.com>,
	dri-devel@lists.freedesktop.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH 1/2] drm/mediatek: mtk_hdmi: Fix NULL pointer race when reading the ELD
Date: Fri,  1 Jan 2027 23:05:59 +0100
Message-ID: <20270101220602.159297-1-pmenzel@molgen.mpg.de>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1798841176; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=TYBhMz3J8GON6b+dto2+vgPdyKk4//U2HAP5x7A2giA=; 
	b=dJL5usC5ZNR/dVu3Vuc9bD+W9E+LW6fIdn/PtCwgxpVoDSNkMqbsjJtiLXXYgdDijTFhsv0Js0PI
	wn6YnNIm6y2UezIhEkYAe0r0sf+/HrUu/Jn9dW6ZW9QkLE/OCW31DDF75/z7JfJBC8Vm0mjH+PI44L
	R+5dYb0n6AoqpRY8G1+NSWwsJdgPyal2egFBv2r9RQ9gTLuV8Cu9/pIqwCjeeGbh/gu76qip7rGaJJ
	6FEgWC1vxAh5X5Z9f86VN4XBu9HQ9YlNxjnK6CIS5izbf7MJZyfd/L99XPrKrvJKlxBB2J+x/PCQUa
	ZehSvTC8Mu7BQsurh1IZWaaNikJh0y4w==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_140716_060620_ACB042A7 
X-CRM114-Status: GOOD (  15.80  )
X-Spam-Score: -4.4 (----)
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mtk_hdmi_bridge_atomic_disable() clears `curr_conn` before `enabled`, while
mtk_hdmi_audio_get_eld() dereferences `curr_conn` if `enabled` is set. The
audio codec calls the latter when a stream is opened, and nothing
serialises that with a modeset. Opening a stream while the output is being
disabled can therefore dereference a NULL pointer.

Swapping the two assignments alone would only narrow the window. So also
read the pointer once, and check it before using it. The connector itself
lives as long as the DRM device.

Found by code review, the crash has not been observed.

Tested on the Acer Chromebook R13 (MT8173) with an emulated display: a
test module signals the hotplug, and the EDID is overridden through
debugfs. Opening 112 HDMI audio streams while the output is switched off
and on 134 times logs no oops or `WARNING`. This only shows that the patch
does no harm, as the crash has not been reproduced without it.

Fixes: 2e4773915223 ("drm/mediatek: Don't support hdmi connector creation")
Cc: Chen-Yu Tsai <wenst@chromium.org>
Cc: Ryan Brue <ryanbrue.dev@gmail.com>
Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---

Notes:
    Developed with the help of an LLM coding assistant (Claude Code, claude-opus-5-6).
    
    The test kernel was based on v7.4-23034-g4282ca8931bb with unrelated device patches. It also contained patch 2 and an ASoC hdmi-codec patch, which I send separately.
    
    The test module points the MediaTek CEC driver at a fake register page with the hotplug bits set, and calls its hotplug callback.

 drivers/gpu/drm/mediatek/mtk_hdmi.c        | 5 +++--
 drivers/gpu/drm/mediatek/mtk_hdmi_common.c | 6 ++++--
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/mediatek/mtk_hdmi.c b/drivers/gpu/drm/mediatek/mtk_hdmi.c
index 781177a1f190f..0001542f42027 100644
--- a/drivers/gpu/drm/mediatek/mtk_hdmi.c
+++ b/drivers/gpu/drm/mediatek/mtk_hdmi.c
@@ -1010,9 +1010,10 @@ static void mtk_hdmi_bridge_atomic_disable(struct drm_bridge *bridge,
 	clk_disable_unprepare(hdmi->clk[MTK_HDMI_CLK_HDMI_PIXEL]);
 	clk_disable_unprepare(hdmi->clk[MTK_HDMI_CLK_HDMI_PLL]);
 
-	hdmi->curr_conn = NULL;
-
 	hdmi->enabled = false;
+
+	/* Pairs with the READ_ONCE() in mtk_hdmi_audio_get_eld() */
+	WRITE_ONCE(hdmi->curr_conn, NULL);
 }
 
 static void mtk_hdmi_bridge_atomic_post_disable(struct drm_bridge *bridge,
diff --git a/drivers/gpu/drm/mediatek/mtk_hdmi_common.c b/drivers/gpu/drm/mediatek/mtk_hdmi_common.c
index 8e8ea4111351f..0d3d5db441602 100644
--- a/drivers/gpu/drm/mediatek/mtk_hdmi_common.c
+++ b/drivers/gpu/drm/mediatek/mtk_hdmi_common.c
@@ -179,9 +179,11 @@ EXPORT_SYMBOL_NS_GPL(mtk_hdmi_audio_params, "DRM_MTK_HDMI");
 int mtk_hdmi_audio_get_eld(struct device *dev, void *data, uint8_t *buf, size_t len)
 {
 	struct mtk_hdmi *hdmi = dev_get_drvdata(dev);
+	struct drm_connector *conn = READ_ONCE(hdmi->curr_conn);
 
-	if (hdmi->enabled)
-		memcpy(buf, hdmi->curr_conn->eld, min(sizeof(hdmi->curr_conn->eld), len));
+	/* The bridge can be disabled at any time, so check the pointer, too. */
+	if (hdmi->enabled && conn)
+		memcpy(buf, conn->eld, min(sizeof(conn->eld), len));
 	else
 		memset(buf, 0, len);
 

base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
-- 
2.56.1


