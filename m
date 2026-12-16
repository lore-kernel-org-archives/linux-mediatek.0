Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF377606A337
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 01:12:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0flKJQRP;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ty4sa6bB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TtUkuWeF7SKW2aXTftl3fo5bJ6DzRPLRJtMyrbnbizI=; b=0flKJQRP4YvDVH
	hMDj0gmyjFdMYFseoHBAvNYf1vzpAGjfytpVPYjgVniZsgDYxgLNeFXaOBX823NucJ+jK+hrGeCne
	DH7iXnEohRhiXEKFUeI3iJP+s8+0sKWubbjYsYOnYOBGDhWfBv0jRMtTFOvm8ZNW2qRJFNVr5OjSV
	hbBrvvUXWeqxSZeRroXAU/yEBZ5ejhpfPniNUPxD4L0u1I2WmsIKtw9p9dnrjboEKGqy7uLJoyjRT
	ZPQUAnKBtq6hJnPb/04amjzLqNbpvr1ABVXZNnEBrUB0slGBHscs4d8r6sRn613XaA8nR3fNeyHTR
	oZXgVUZf94HpgBvS9CNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xddZb-0000000C1Fh-1UpU;
	Wed, 16 Dec 2026 01:12:51 +0000
Received: from mail-oa1-x2c.google.com ([2001:4860:4864:20::2c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xddZW-0000000C1BC-0ics
	for linux-mediatek@lists.infradead.org;
	Wed, 16 Dec 2026 01:12:47 +0000
Received: by mail-oa1-x2c.google.com with SMTP id 586e51a60fabf-4b563403c7eso414015fac.1
        for <linux-mediatek@lists.infradead.org>; Tue, 15 Dec 2026 17:12:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797383565; x=1797988365; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TtUkuWeF7SKW2aXTftl3fo5bJ6DzRPLRJtMyrbnbizI=;
        b=Ty4sa6bBPkz7+6A4CAZ9GxVGr2H9YqMPRuATRRoFHBfo+1QIuShhj5Ra1K31d/oOQb
         +ofPVafsyZLPpH0niHdGZ+7/Qctp1/J4gfH3Ss0R8nZ4EucEGG+V+8gwV7xjjZkqScbI
         +0aDYZS9Ami9bzA5tm1PI9t5Mz9hipQqobtkCkBAkgILrGna7bVVWSNZyeNu/2Nm9MGJ
         e3rDWhjLV5m0xGrVdmG/pnTwMBSws6RXoQF0By9XgmDLl8gC8I+etPYnUQPiKjsl/3Hy
         qido+zx0/ZIdKh1t+oIYLHP5bm0063WHPZ7aCVmNsd4ZWQEpOI/tH3RMC+waTMvdgxKS
         5QLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383565; x=1797988365;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TtUkuWeF7SKW2aXTftl3fo5bJ6DzRPLRJtMyrbnbizI=;
        b=ULLNC3125PpAbYCD/XS/Ll0JU5GNOIHeXuM9G1NvnfhfwR5h4dsclIDZ+h+2efS3kq
         ZnILy9FnVWfJv26AEvmXhWHY+nM2d/moVL0/iHPFpWNUc63uW4LYDxZe1zIrMWP2fffQ
         IJyvGRDHy0SB/4tmyEY5hieN0nAcIhi0TFHAZdLQ0hyRyypW/Z9pr0vxA7sPR7i8ntC/
         FYs0lnaKThXVlt7v5q4fINcMr7oc2Ep7niAFDVu/ILRxlgfaJuCaJx3LFfTAxrjRqJQ0
         qfJwRD3+rqNbq4JLst33nbtvWYfXvu2I9I2D7rQaXGXHENyBc1BNZBclfOk3HPIultnD
         bPAw==
X-Forwarded-Encrypted: i=1; AL+hErGrfuORzSsA3qsSKW+MpO8OYJYgUr2TzdNgIM9WuhH7HoAeXH1NkuY2minFLAqjT5qdj6EoLJxgrr4usAfwpQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uFui6UDFKRPKZlAWic1q7pfsgzuUVyt2y9pEObP53eULmMrgRTj
	YJ8SsHgrP1ZPuKbp0XELgjlv58RNAbX2IYgjLcpJ4XXprqFPCBvvsER1
X-Gm-Gg: AZFdTZdTHYQMx8kdKoBZWjBWhSzrPD/fk+5zQAvpV0L4xnkXZTPwtf2+hWwOuzIq2U7
	4jmzu6ocRxogkLHM3A7M33pVVYL1xSNhozGpWtuW0qI/rLOGT3hmsBUtbFf7DTgvg0MR/jWEPiK
	7kxN02gPziNFxb7eS8ZUufdbD0nwJLjbRYD8pCX8qUfQr+rPdQR4N7PJ7g/+M5PI6UA3n4Gm7co
	GHBtRL6K7URpOVpr0PbMajCgjE+ZwUJ9uFGhB1j930f34/zjoronNZfStQrOt4CvxOIa8CRAnuU
	yccupnzZhrEm8OxAU3ErtGT+e2avVRhls8BIKiuEtKDCstLxJmPF0rQVbBkwV5eylwuX8B+vcIr
	EpwVOGEXxvh2+74V3dAeNPIXAqoFT2T14HgHd3dz3hXRzqW+K0ztnZtPN4+MjMXwsOEbwL5cNbC
	+Bi2yWvcXeCREZiGCZCexNVTYv9u3ZXKgXosvRDEX8eDEeae+OLFqtI6M/ZoBIVDH+Bv5+Pafdw
	eOT6FKIDa6OnjEK+Hsv6/lD9RKIpNRLkXvP/O54KfYClq0KCsOoRabuM05JLI/ubW/sDNdQONVb
	UiqJHv5KeMn9mScQNCyxzQmqiKhrcWeV0x9rfA45S55Lb+QR+kmZkgnlHAjHp4DWT7NuPORSFjZ
	Q1PyoHy5hML/MK9fLH7mCcU7q65L6UMlff1Nl7pi6dQzlzsMBm0YlyxefDaRXfJR6Y/h0Q27uFN
	0Ob9yI4aFTSD7WWSVdol7Y39x8/J8eW8IU/nzYTmLpUcDVP55yibfEslxXidVTdSI7NGdNlTzlf
	nU=
X-Received: by 2002:a4a:e907:0:b0:71c:5dc6:e375 with SMTP id 006d021491bc7-71ff1a5eb8dmr508682eaf.16.1797383565414;
        Tue, 15 Dec 2026 17:12:45 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm3074160fac.2.2026.12.15.17.12.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:12:44 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 18:12:21 -0700
Subject: [PATCH v4 10/20] clk: mediatek: Restore the bypassed mux parent
 only for its clock change
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-clk-parent-abort-v1-v4-10-fbef37de800e@gmail.com>
References: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
In-Reply-To: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Chen-Yu Tsai <wenst@chromium.org>, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_171246_231264_84F2F6F5 
X-CRM114-Status: GOOD (  15.55  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If a peer vetoes a clock change before the mux notifier runs, the
abort handler can select parent zero or a parent saved for an earlier
change. A nested change can also overwrite the saved parent while the
mux is on its temporary bypass clock.

Reserve the saved parent for the change that selected bypass, after
checking that the current parent can be restored. Ignore completions
that do not own that reservation. Report a failed restore without
stopping the remaining completion callbacks.

Fixes: b66add7a74e8 ("clk: mediatek: mux: add clk notifier functions")
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>
Cc: Chen-Yu Tsai <wenst@chromium.org>
Cc: Miles Chen <miles.chen@mediatek.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-mediatek@lists.infradead.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/clk/mediatek/clk-mux.c | 23 +++++++++++++++++------
 drivers/clk/mediatek/clk-mux.h |  2 ++
 2 files changed, 19 insertions(+), 6 deletions(-)

diff --git a/drivers/clk/mediatek/clk-mux.c b/drivers/clk/mediatek/clk-mux.c
index 5f4b07e7c757..a1a49a835213 100644
--- a/drivers/clk/mediatek/clk-mux.c
+++ b/drivers/clk/mediatek/clk-mux.c
@@ -414,20 +414,31 @@ static int mtk_clk_mux_notifier_cb(struct notifier_block *nb,
 	struct clk_notifier_data *data = _data;
 	struct clk_hw *hw = __clk_get_hw(data->clk);
 	struct mtk_mux_nb *mux_nb = to_mtk_mux_nb(nb);
-	int ret = 0;
+	u8 index;
+	int ret;
 
 	switch (event) {
 	case PRE_RATE_CHANGE:
-		mux_nb->original_index = mux_nb->ops->get_parent(hw);
+		index = mux_nb->ops->get_parent(hw);
+		if (index >= clk_hw_get_num_parents(hw) ||
+		    !clk_notifier_prepare(&mux_nb->guard, data))
+			return NOTIFY_BAD;
+		mux_nb->original_index = index;
 		ret = mux_nb->ops->set_parent(hw, mux_nb->bypass_index);
-		break;
+		return notifier_from_errno(ret);
 	case POST_RATE_CHANGE:
 	case ABORT_RATE_CHANGE:
+		if (!clk_notifier_complete(&mux_nb->guard, data))
+			return NOTIFY_DONE;
+
 		ret = mux_nb->ops->set_parent(hw, mux_nb->original_index);
-		break;
+		if (ret)
+			pr_err_ratelimited("%s: failed to restore clock parent: %d\n",
+					   clk_hw_get_name(hw), ret);
+		return NOTIFY_OK;
+	default:
+		return NOTIFY_DONE;
 	}
-
-	return notifier_from_errno(ret);
 }
 
 int devm_mtk_clk_mux_notifier_register(struct device *dev, struct clk *clk,
diff --git a/drivers/clk/mediatek/clk-mux.h b/drivers/clk/mediatek/clk-mux.h
index 1a9baf306b4a..e50f0c2e7c8d 100644
--- a/drivers/clk/mediatek/clk-mux.h
+++ b/drivers/clk/mediatek/clk-mux.h
@@ -7,6 +7,7 @@
 #ifndef __DRV_CLK_MTK_MUX_H
 #define __DRV_CLK_MTK_MUX_H
 
+#include <linux/clk.h>
 #include <linux/notifier.h>
 #include <linux/spinlock.h>
 #include <linux/types.h>
@@ -221,6 +222,7 @@ void mtk_clk_unregister_muxes(const struct mtk_mux *muxes, int num,
 
 struct mtk_mux_nb {
 	struct notifier_block	nb;
+	struct clk_notifier_guard guard;
 	const struct clk_ops	*ops;
 
 	u8	bypass_index;	/* Which parent to temporarily use */

-- 
2.53.0


