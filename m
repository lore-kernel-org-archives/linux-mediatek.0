Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3B5A606A31A
	for <linux-mediatek@archiver.kernel.org>; Wed,  2 Dec 2026 11:28:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yGuHoXiW;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=S5lkt/DM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=QGs4icr9/Buq0ycTBajE7vx1JDxeDAX0aRR96yNSINk=; b=yGuHoXiWiel6/B1HjAlv5jbmM3
	2yW6QWBDIUeo30dc5eoBd1QYm3r0arfMrwm6Nq4UmQSWwkI82/+DzOI+VryTX2Q7gmuvC/J26AYBs
	aSnWWp2+IdiilPO7DZvWEP/uuGrm4iG432MV250+akpZ87nlj9RwucD2uHURuqrbu0guDy0ZvpaJ1
	k+gt5hOlGpHyFs5t/Iq9ARG11Xjej4ZW3M1j02sE40NoQjcP0u48bEXKyQCo4mHK6N41ZGjBp1hyf
	gxmXiaCRRIic9ntCSXIZxknezwgkvYgD68OboXwLzAWCU4rEl42nCAcvFEaJbyhNN/90tNAhsDO9S
	brJP9E9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYiVy-0000000BJ3a-29fk;
	Wed, 02 Dec 2026 11:28:46 +0000
Received: from mail-m49197.qiye.163.com ([45.254.49.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYiVu-0000000BJ2p-008T;
	Wed, 02 Dec 2026 11:28:44 +0000
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56d4c0554;
	Wed, 2 Dec 2026 19:28:35 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: chunkuang.hu@kernel.org,
	p.zabel@pengutronix.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com
Cc: ck.hu@mediatek.com,
	amergnat@baylibre.com,
	dri-devel@lists.freedesktop.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] drm/mediatek: dp: Fix potential stale PHY device on probe failure
Date: Wed,  2 Dec 2026 19:28:35 +0800
Message-ID: <20261202-85cdeb22ca-drm-mediatek@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa236837a0903a1kunmb5fbdd1057fa49
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCSx0aVh5NTEpNS0lCHh5PSlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=S5lkt/DMUqSqmkScy/zEmeomSJymkUKcuGCYd6TnzLVCehsMLtldLmkH6ujDbwZ5kOMkz76CvxZ+jaewPlYR5dV+9r20yGvQSL/oV0G970KQkqb2iRbDxti6g3a8C/63M+4NAjQHbmWVpgaY2EUlylCe9Pc9iIZ8ntTHhGenbxo=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=QGs4icr9/Buq0ycTBajE7vx1JDxeDAX0aRR96yNSINk=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_032842_956721_090D3FD5 
X-CRM114-Status: GOOD (  10.49  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The DP PHY child keeps a pointer to the parent regmap. A later DP probe
failure releases that regmap but leaves the child registered, allowing
its PHY operations to access freed storage.

Manage child removal with the parent so it also runs on probe failure,
before the parent regmap is released.

This issue was found by our static analysis tool under development.

Fixes: caf2ae486742 ("drm/mediatek: dp: Add support for embedded DisplayPort aux-bus")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/gpu/drm/mediatek/mtk_dp.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/mediatek/mtk_dp.c b/drivers/gpu/drm/mediatek/mtk_dp.c
index 974c4fff6fd3..b3c8b1088c47 100644
--- a/drivers/gpu/drm/mediatek/mtk_dp.c
+++ b/drivers/gpu/drm/mediatek/mtk_dp.c
@@ -2688,6 +2688,11 @@ static int mtk_dp_register_audio_driver(struct device *dev)
 	return PTR_ERR_OR_ZERO(mtk_dp->audio_pdev);
 }
 
+static void mtk_dp_unregister_phy(void *data)
+{
+	platform_device_unregister(data);
+}
+
 static int mtk_dp_register_phy(struct mtk_dp *mtk_dp)
 {
 	struct device *dev = mtk_dp->dev;
@@ -2708,7 +2713,7 @@ static int mtk_dp_register_phy(struct mtk_dp *mtk_dp)
 		return dev_err_probe(dev, PTR_ERR(mtk_dp->phy), "Failed to get phy\n");
 	}
 
-	return 0;
+	return devm_add_action_or_reset(dev, mtk_dp_unregister_phy, mtk_dp->phy_dev);
 }
 
 static int mtk_dp_edp_link_panel(struct drm_dp_aux *mtk_aux)
@@ -2869,7 +2874,6 @@ static void mtk_dp_remove(struct platform_device *pdev)
 	pm_runtime_disable(&pdev->dev);
 	if (mtk_dp->data->bridge_type != DRM_MODE_CONNECTOR_eDP)
 		timer_delete_sync(&mtk_dp->debounce_timer);
-	platform_device_unregister(mtk_dp->phy_dev);
 	if (mtk_dp->audio_pdev)
 		platform_device_unregister(mtk_dp->audio_pdev);
 }

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

