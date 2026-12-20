Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74049606A325
	for <linux-mediatek@archiver.kernel.org>; Sun, 20 Dec 2026 10:02:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=unj26qzk;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=NrkKMS5a
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:To:From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Hz4mIssV0QWqbveUu7XMvskblxkhBRmoG8xdNXMgZr4=; b=unj26qzkBULwVr7XGj//O4QBMj
	TiswJd297fr3aSCzItFCEH3h4QG8afQ0LiPBmAPlAMTVhXEqQ2BMivnyYqFJY28BHp90GQWO6D6WL
	ZgYx9IC1o8E7rp0CJJVOTAznK22ZtpWs7eNwf+p8GMwocGAJvxllPfMkCAUeR3Q+mVJUobDUhr2QX
	T2Jwo2bHIwEJcenmzlrBK+ElzL4fXn/IOmX/jSSTgtFBnMGjABfwoE+cz72oH5htrY49pezwZPdAu
	WVw+dJ6LOhGIPKLZhRoDL1fbE5Ija7/CW0oei+WisZggYq8abyVxVPDClhsFzsf+cK5uWrreW1QI1
	nxnGCLFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfDkh-000000060Tv-08zg;
	Sun, 20 Dec 2026 10:02:51 +0000
Received: from mailgw01.mediatek.com ([216.200.240.184])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfDjF-00000005zAg-2Fvp;
	Sun, 20 Dec 2026 10:01:32 +0000
X-UUID: 4d13aad0fc5c11f1a36277631523a8d6-20261220
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From; bh=Hz4mIssV0QWqbveUu7XMvskblxkhBRmoG8xdNXMgZr4=;
	b=NrkKMS5aU2MRCuWV4hH7psbLF1IJcYz6zIw4l0Skw77P8zO50/N5JbY1ayJCmyYAM9dSyhS1KqR/Xc8g8rnpBtYLjfCFNF/9MdTGpI8Sv3pT0yDZoq70DpNo9YopKME63aKrn5iSQ+n6TegLmK7QwwX+TupYKKvpnJnQumIPgJA=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:d421807b-71a1-4b16-afce-826506546633,IP:0,U
	RL:0,TC:0,Content:-25,EDM:-25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACT
	ION:release,TS:-50
X-CID-META: VersionHash:d36851b,CLOUDID:9edf9e5d-015b-4567-a751-877975c3a545,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:2,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,
	COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 4d13aad0fc5c11f1a36277631523a8d6-20261220
Received: from mtkmbs10n1.mediatek.inc [(172.21.101.34)] by mailgw01.mediatek.com
	(envelope-from <kyrie.wu@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1318569934; Sun, 20 Dec 2026 03:01:18 -0700
Received: from mtkmbs11n1.mediatek.inc (172.21.101.185) by
 mtkmbs13n2.mediatek.inc (172.21.101.108) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 20 Dec 2026 18:01:15 +0800
Received: from gcnsap21.gcn.mediatek.inc (10.17.81.22) by
 mtkmbs11n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Sun, 20 Dec 2026 18:01:13 +0800
From: Kyrie Wu <kyrie.wu@mediatek.com>
To: Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>, Sakari Ailus
	<sakari.ailus@linux.intel.com>, Laurent Pinchart
	<laurent.pinchart@ideasonboard.com>, Mauro Carvalho Chehab
	<mchehab@kernel.org>, Tiffany Lin <tiffany.lin@mediatek.com>, Andrew-CT Chen
	<andrew-ct.chen@mediatek.com>, Yunfei Dong <yunfei.dong@mediatek.com>,
	Minghsiu Tsai <minghsiu.tsai@mediatek.com>, Houlong Wei
	<houlong.wei@mediatek.com>, Nathan Chancellor <nathan@kernel.org>, "Nick
 Desaulniers" <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>, Nicolas Dufresne
	<nicolas.dufresne@collabora.com>, Kyrie Wu <kyrie.wu@mediatek.com>, "Hans
 Verkuil" <hverkuil+cisco@kernel.org>, Sebastian Fricke
	<sebastian.fricke@collabora.com>, Guangshuo Li <lgs201920130244@gmail.com>,
	Michael Bommarito <michael.bommarito@gmail.com>, Haoxiang Li
	<lihaoxiang@isrc.iscas.ac.cn>, Qianfeng Rong <rongqianfeng@vivo.com>,
	Tzung-Bi Shih <tzungbi@kernel.org>, Alexandre Courbot
	<acourbot@chromium.org>, Xiaoyong Lu <xiaoyong.lu@mediatek.com>, George Sun
	<george.sun@mediatek.com>, <linux-remoteproc@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-mediatek@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <linux-media@vger.kernel.org>,
	<llvm@lists.linux.dev>
Subject: [PATCH 25/34] media: mediatek: vcodec: finalize VPU callbacks and provider references
Date: Sun, 20 Dec 2026 18:00:19 +0800
Message-ID: <20261220100028.2627682-26-kyrie.wu@mediatek.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220100028.2627682-1-kyrie.wu@mediatek.com>
References: <20261220100028.2627682-1-kyrie.wu@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_020121_633844_137E1F3D 
X-CRM114-Status: GOOD (  12.75  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Keep the VPU provider reference across decoder runtime close and release it
only during final teardown. Unregister installed IPI callbacks and the
selected watchdog callback before dropping the provider reference.

Publish watchdog callbacks only after firmware-state allocation succeeds
and propagate watchdog registration failure with a balanced provider put.
Preserve existing VPU firmware-loading behavior for reopen and encoder
users.

Signed-off-by: Kyrie Wu <kyrie.wu@mediatek.com>
---
 .../vcodec/common/mtk_vcodec_fw_vpu.c         | 43 ++++++++++++++++---
 1 file changed, 36 insertions(+), 7 deletions(-)

diff --git a/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_fw_vpu.c b/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_fw_vpu.c
index c0ce9f7dcf3d..cdd5a0359fcd 100644
--- a/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_fw_vpu.c
+++ b/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_fw_vpu.c
@@ -38,8 +38,28 @@ static int mtk_vcodec_vpu_ipi_send(struct mtk_vcodec_fw *fw, int id, void *buf,
 	return vpu_ipi_send(fw->pdev, id, buf, len);
 }
 
-static void mtk_vcodec_vpu_release(struct mtk_vcodec_fw *fw)
+static void mtk_vcodec_vpu_unregister_ipis(struct mtk_vcodec_fw *fw)
 {
+	unsigned long id;
+
+	for_each_set_bit(id, fw->registered_ipis, MTK_VCODEC_MAX_IPIS) {
+		vpu_ipi_register(fw->pdev, id, NULL, NULL, NULL);
+		clear_bit(id, fw->registered_ipis);
+	}
+}
+
+static void mtk_vcodec_vpu_runtime_release(struct mtk_vcodec_fw *fw)
+{
+	mtk_vcodec_vpu_unregister_ipis(fw);
+}
+
+static void mtk_vcodec_vpu_deinit(struct mtk_vcodec_fw *fw)
+{
+	enum rst_id id = fw->fw_use == DECODER ? VPU_RST_DEC : VPU_RST_ENC;
+
+	mtk_vcodec_fw_runtime_release(fw);
+	mtk_vcodec_vpu_unregister_ipis(fw);
+	vpu_wdt_reg_handler(fw->pdev, NULL, NULL, id);
 	put_device(&fw->pdev->dev);
 }
 
@@ -82,7 +102,9 @@ static const struct mtk_vcodec_fw_ops mtk_vcodec_vpu_msg = {
 	.map_dm_addr = mtk_vcodec_vpu_map_dm_addr,
 	.ipi_register = mtk_vcodec_vpu_set_ipi_register,
 	.ipi_send = mtk_vcodec_vpu_ipi_send,
-	.release = mtk_vcodec_vpu_release,
+	.release = mtk_vcodec_vpu_deinit,
+	.runtime_release = mtk_vcodec_vpu_runtime_release,
+	.deinit = mtk_vcodec_vpu_deinit,
 };
 
 struct mtk_vcodec_fw *mtk_vcodec_fw_vpu_init(void *priv, enum mtk_vcodec_fw_use fw_use)
@@ -91,6 +113,7 @@ struct mtk_vcodec_fw *mtk_vcodec_fw_vpu_init(void *priv, enum mtk_vcodec_fw_use
 	struct platform_device *plat_dev;
 	struct mtk_vcodec_fw *fw;
 	enum rst_id rst_id;
+	int ret;
 
 	if (fw_use == ENCODER) {
 		struct mtk_vcodec_enc_dev *enc_dev = priv;
@@ -113,11 +136,6 @@ struct mtk_vcodec_fw *mtk_vcodec_fw_vpu_init(void *priv, enum mtk_vcodec_fw_use
 		return ERR_PTR(-EINVAL);
 	}
 
-	if (fw_use == DECODER)
-		vpu_wdt_reg_handler(fw_pdev, mtk_vcodec_vpu_reset_dec_handler, priv, rst_id);
-	else
-		vpu_wdt_reg_handler(fw_pdev, mtk_vcodec_vpu_reset_enc_handler, priv, rst_id);
-
 	fw = devm_kzalloc_obj(&plat_dev->dev, *fw);
 	if (!fw) {
 		put_device(&fw_pdev->dev);
@@ -128,6 +146,17 @@ struct mtk_vcodec_fw *mtk_vcodec_fw_vpu_init(void *priv, enum mtk_vcodec_fw_use
 	fw->pdev = fw_pdev;
 	fw->fw_use = fw_use;
 
+	if (fw_use == DECODER)
+		ret = vpu_wdt_reg_handler(fw_pdev, mtk_vcodec_vpu_reset_dec_handler,
+					  priv, rst_id);
+	else
+		ret = vpu_wdt_reg_handler(fw_pdev, mtk_vcodec_vpu_reset_enc_handler,
+					  priv, rst_id);
+	if (ret) {
+		put_device(&fw_pdev->dev);
+		return ERR_PTR(ret);
+	}
+
 	return fw;
 }
 EXPORT_SYMBOL_GPL(mtk_vcodec_fw_vpu_init);

