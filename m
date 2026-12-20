Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2204606A325
	for <linux-mediatek@archiver.kernel.org>; Sun, 20 Dec 2026 10:03:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JsLGjmA5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=RSirkQix;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=B0wBJ8eH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:To:From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hWxHDVVA6S2zehKLau+cu5mChE7N8isryFVB/1bCjt8=; b=JsLGjmA5rERi0VaHJjvo2cm1Bw
	nCLizs2b+YH+AMfL+rOFwwahWAW71nQ+HMudYmR0Hb2QUOpGOz7TS3m/hVFsEN7pKk9R9Oy3OVRIB
	wJr8fnwbnwwxXBUnJIfGdN0Waq9KE183PqNkGi1lX4g7lfawvNtSBtO+xM+OJmYqK8i3HCVNxnlsm
	ktgIJoHctZ9joql4kB2+UfKGFEEIJq302/AoAekK8rcGKBMUPBn/c3CTy/0bl3e0cPwLrDTcrZMms
	1D+TwCJmWxGVSWelqQXDqdDNazYN8QbQ8ZItMv/85fFZQSkdK/g1IbRLjMVQqWjgUpk/tbeLIgHGY
	1if8scVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfDlG-000000060yR-11NJ;
	Sun, 20 Dec 2026 10:03:26 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfDjZ-00000005zVT-0cVv
	for linux-mediatek@bombadil.infradead.org;
	Sun, 20 Dec 2026 10:01:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Type:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description;
	bh=hWxHDVVA6S2zehKLau+cu5mChE7N8isryFVB/1bCjt8=; b=RSirkQixdj75cavzEOHFNAevxu
	xJ6NFuhmLIOBEUrhkRGSXwnvKaA7QKDE6ddSNF+ORcslHAKtjogk8/Hd9jr5zxf/4kos+KoiVisV6
	xqL7iigUh3UFv0cAxfjm9PiOUS6atleAXCppRClFUtAlXHUQgK5QcBjdSYxVaBNjP/ScDlzH3lRTc
	04wvelxeRuBLXNRM3yi0WuyHqifdopF8rN96PBA2Yba72ZfXG6TmU0tJIQyRjEhTrdned/Ngejl8V
	MpXx+q6gdWtuMfh+FJghQT8WG66Dib+w0Lskleu4FHJO2qrem6MoPZcCyhHgBOPpzdw+tqlQ6RWCm
	TABKgaNg==;
Received: from mailgw02.mediatek.com ([216.200.240.185])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfDjU-0000000CQVu-3hyD
	for linux-mediatek@lists.infradead.org;
	Sun, 20 Dec 2026 10:01:40 +0000
X-UUID: 4bd56582fc5c11f1a170bf5142e12a73-20261220
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From; bh=hWxHDVVA6S2zehKLau+cu5mChE7N8isryFVB/1bCjt8=;
	b=B0wBJ8eHsunojceRrsJN/rlJvRYwr2+rq20sbHknNuTXRSRpOdMRKz7aLt19Ra9JM5cai0e9GucQZcJM08p2njK2wgDYULEliYvn1Zo83rvC1xpR+bCYwGbSCWVVPuQJag7cQ4M2Umras8z1aRWk2Uot578uVBAhkLVPtfWWW94=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:99a231ab-c186-41ee-b26b-0c0652a53cdb,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:ad172b22-bdbe-4947-90a2-b6d10ffcbddc,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil
	,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 4bd56582fc5c11f1a170bf5142e12a73-20261220
Received: from mtkmbs09n2.mediatek.inc [(172.21.101.94)] by mailgw02.mediatek.com
	(envelope-from <kyrie.wu@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 774327867; Sun, 20 Dec 2026 03:01:16 -0700
Received: from mtkmbs11n1.mediatek.inc (172.21.101.185) by
 MTKMBS09N2.mediatek.inc (172.21.101.94) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 20 Dec 2026 18:01:13 +0800
Received: from gcnsap21.gcn.mediatek.inc (10.17.81.22) by
 mtkmbs11n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Sun, 20 Dec 2026 18:01:12 +0800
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
Subject: [PATCH 24/34] media: mediatek: vcodec: balance SCP firmware and IPI teardown
Date: Sun, 20 Dec 2026 18:00:18 +0800
Message-ID: <20261220100028.2627682-25-kyrie.wu@mediatek.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220100028.2627682-1-kyrie.wu@mediatek.com>
References: <20261220100028.2627682-1-kyrie.wu@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_100137_869502_9653BE3E 
X-CRM114-Status: GOOD (  12.04  )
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

Unregister installed SCP IPIs before shutting down decoder firmware on
last-context close. Retain the SCP provider reference for reopen and
release it exactly once during final teardown.

Use the recorded IPI bitmap for both runtime and final cleanup, allow
explicit IPI unregister, and preserve the selected firmware-use value.
Initialization failures continue to balance the SCP provider get/put.

Signed-off-by: Kyrie Wu <kyrie.wu@mediatek.com>
---
 .../vcodec/common/mtk_vcodec_fw_scp.c         | 30 +++++++++++++++++--
 1 file changed, 28 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_fw_scp.c b/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_fw_scp.c
index 73039adda4a8..79bec1106d37 100644
--- a/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_fw_scp.c
+++ b/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_fw_scp.c
@@ -29,6 +29,11 @@ static int mtk_vcodec_scp_set_ipi_register(struct mtk_vcodec_fw *fw, int id,
 					   mtk_vcodec_ipi_handler handler,
 					   const char *name, void *priv)
 {
+	if (!handler) {
+		scp_ipi_unregister(fw->scp, id);
+		return 0;
+	}
+
 	return scp_ipi_register(fw->scp, id, handler, priv);
 }
 
@@ -38,8 +43,26 @@ static int mtk_vcodec_scp_ipi_send(struct mtk_vcodec_fw *fw, int id, void *buf,
 	return scp_ipi_send(fw->scp, id, buf, len, wait);
 }
 
-static void mtk_vcodec_scp_release(struct mtk_vcodec_fw *fw)
+static void mtk_vcodec_scp_unregister_ipis(struct mtk_vcodec_fw *fw)
+{
+	unsigned long id;
+
+	for_each_set_bit(id, fw->registered_ipis, MTK_VCODEC_MAX_IPIS) {
+		scp_ipi_unregister(fw->scp, id);
+		clear_bit(id, fw->registered_ipis);
+	}
+}
+
+static void mtk_vcodec_scp_runtime_release(struct mtk_vcodec_fw *fw)
+{
+	mtk_vcodec_scp_unregister_ipis(fw);
+	rproc_shutdown(scp_get_rproc(fw->scp));
+}
+
+static void mtk_vcodec_scp_deinit(struct mtk_vcodec_fw *fw)
 {
+	mtk_vcodec_fw_runtime_release(fw);
+	mtk_vcodec_scp_unregister_ipis(fw);
 	scp_put(fw->scp);
 }
 
@@ -50,7 +73,9 @@ static const struct mtk_vcodec_fw_ops mtk_vcodec_rproc_msg = {
 	.map_dm_addr = mtk_vcodec_vpu_scp_dm_addr,
 	.ipi_register = mtk_vcodec_scp_set_ipi_register,
 	.ipi_send = mtk_vcodec_scp_ipi_send,
-	.release = mtk_vcodec_scp_release,
+	.release = mtk_vcodec_scp_deinit,
+	.runtime_release = mtk_vcodec_scp_runtime_release,
+	.deinit = mtk_vcodec_scp_deinit,
 };
 
 struct mtk_vcodec_fw *mtk_vcodec_fw_scp_init(void *priv, enum mtk_vcodec_fw_use fw_use)
@@ -87,6 +112,7 @@ struct mtk_vcodec_fw *mtk_vcodec_fw_scp_init(void *priv, enum mtk_vcodec_fw_use
 	fw->type = SCP;
 	fw->ops = &mtk_vcodec_rproc_msg;
 	fw->scp = scp;
+	fw->fw_use = fw_use;
 
 	return fw;
 }

