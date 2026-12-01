Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22F63606A31A
	for <linux-mediatek@archiver.kernel.org>; Tue,  1 Dec 2026 11:28:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MneLlSiC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=B6rlv5VL;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=IibGDGUz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/BTyU+HtcEDpSs8Bi/6UG0DGimzryWy5qq85P5AzUGU=; b=MneLlSiCGNedRjJKbH//CmH3Mm
	ifencyXlHcPV+9M+65IKN/yH2VppXdckYC69vTynlQKSMBJ1JAmTdZQXhBxwQDPnD16d5Cy+AJfHJ
	2vAgcZR/WAV05y+qSiY4HhE9GB4P07G+T2Yw+SNfKxSDmQrdCHbWD7Hhkjo9JgcHGNSCnIUVbef7Y
	1JuQrKmWXXJ/mHcaHVHiYMhgWN3j0O5waCrUthed1tYOjgZE2K57dmOnIB1bNpsABT3N6R8VOOnhn
	5wQw6hEw0lDJNt1a7yEooyphBpSZAuD5S7jD0W46DXZIGBwm38Zks7Dcti2C8K41NzXVT0E7p5qgZ
	PeyIfrUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYM2Q-00000007aZ4-1kma;
	Tue, 01 Dec 2026 11:28:46 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYM1J-00000007a8v-3EdA
	for linux-mediatek@bombadil.infradead.org;
	Tue, 01 Dec 2026 11:27:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Content-Transfer-Encoding
	:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=/BTyU+HtcEDpSs8Bi/6UG0DGimzryWy5qq85P5AzUGU=; b=B6rlv5VLqVSDxhkkaevlNYVjPv
	+H9EHGILmLx8xzBYYFTwJWTHprVxciDl5CO7rmThv0HL8da2+Jnd715ibqnKZww3Y8OvOPdXQZtZC
	JtCbUNRY289bdUo5SZj5r6fzbKNru37bZcZvHXcG1mYTV4OaUbK5+9D0RAH7OI7SnDMssmU6ROYN7
	G9ueAe/a3dPK/ghHtBu2welSH0jy7L5uFM83Xb8os3WwU1qcxBU82hjrdB4ScbuUZ+29OBZl2zPjq
	MSz5waHvhFpFx0r9jOezkt8/oySzTynqdx1v1yBpQL9XLxTNp7OFUvm04uPSeRVibdymsgAIJvPBy
	Vm5nbFlg==;
Received: from [216.200.240.184] (helo=mailgw01.mediatek.com)
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYM1F-0000000AxJU-0CCf
	for linux-mediatek@lists.infradead.org;
	Tue, 01 Dec 2026 11:27:36 +0000
X-UUID: 25fe9bf8ed7a11f1a36277631523a8d6-20261201
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=/BTyU+HtcEDpSs8Bi/6UG0DGimzryWy5qq85P5AzUGU=;
	b=IibGDGUzQzVv1XTEY8kq3C26APRt7Huvn2Mo3OuI7fOWf71Re9IZ8knKKpn3qgsBFN9CcUVmED8DyG3gsUqfz2jiL74L5jrfcvz+An2yWQ/YMZD28OL6kWZLgtBeauKMwIdRzqimaFz+6ygaGFC4LcooD8Yn1x6Xv6SlvqIFbP4=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.21,REQID:83805f73-f6b6-451d-9f6f-d3e7e688a370,IP:0,U
	RL:0,TC:0,Content:100,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:100
X-CID-META: VersionHash:b0318ac,CLOUDID:40770967-4b51-4c95-bb1b-80ac6aad9c96,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|136|836|865|888|898,TC:-5,Content:3|
	15|50|99|100|101|112,EDM:-3|-100,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:ni
	l,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:
	0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SEMANTIC_ACC
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 25fe9bf8ed7a11f1a36277631523a8d6-20261201
Received: from mtkmbs14n2.mediatek.inc [(172.21.101.76)] by mailgw01.mediatek.com
	(envelope-from <jason-jh.lin@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1938857122; Tue, 01 Dec 2026 04:27:10 -0700
Received: from mtkmbs13n1.mediatek.inc (172.21.101.193) by
 mtkmbs13n1.mediatek.inc (172.21.101.193) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 1 Dec 2026 19:27:07 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs13n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Tue, 1 Dec 2026 19:27:07 +0800
From: Jason-JH Lin <jason-jh.lin@mediatek.com>
To: Jassi Brar <jassisinghbrar@gmail.com>, Chun-Kuang Hu
	<chunkuang.hu@kernel.org>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>
Subject: [PATCH 1/2] mailbox: mtk-cmdq: Add mminfra_offset to the error resume address
Date: Tue, 1 Dec 2026 19:26:10 +0800
Message-ID: <20261201112707.644513-2-jason-jh.lin@mediatek.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261201112707.644513-1-jason-jh.lin@mediatek.com>
References: <20261201112707.644513-1-jason-jh.lin@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_112734_188566_127A1225 
X-CRM114-Status: GOOD (  11.10  )
X-Spam-Score: 1.1 (+)
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Cc: Project_Global_Chrome_Upstream_Group@mediatek.com, Zi-Hao Huang <zi-hao.huang@mediatek.com>, Jason-JH Lin <jason-jh.lin@mediatek.com>, linux-kernel@vger.kernel.org, stable@vger.kernel.org, Olivia Wen <olivia.wen@mediatek.com>, Paul-PL Chen <paul-pl.chen@mediatek.com>, linux-mediatek@lists.infradead.org, Chen-yu Tsai <wenst@chromium.org>, Matthias Brugger <matthias.bgg@gmail.com>, linux-arm-kernel@lists.infradead.org
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jason-jh Lin <jason-jh.lin@mediatek.com>

After an error, cmdq_task_handle_error() moves the thread PC to the
next task with next_task->pa_base >> shift. All other writes of a task
address to CMDQ_THR_CURR_ADDR go through cmdq_convert_gce_addr(), which
also adds mminfra_offset. On SoCs with a non-zero mminfra_offset (e.g.
MT8196, SZ_2G), the thread resumes from the wrong PC after an error.

Use cmdq_convert_gce_addr() here as well.

Fixes: ddb5d0c941c6 ("mailbox: mtk-cmdq: Add mminfra_offset configuration for DRAM transaction")
Cc: stable@vger.kernel.org
Signed-off-by: Jason-jh Lin <jason-jh.lin@mediatek.com>
---
 drivers/mailbox/mtk-cmdq-mailbox.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mailbox/mtk-cmdq-mailbox.c b/drivers/mailbox/mtk-cmdq-mailbox.c
index f1eb886368cc..191122b4c94f 100644
--- a/drivers/mailbox/mtk-cmdq-mailbox.c
+++ b/drivers/mailbox/mtk-cmdq-mailbox.c
@@ -300,7 +300,7 @@ static void cmdq_task_handle_error(struct cmdq_task *task)
 	next_task = list_first_entry_or_null(&thread->task_busy_list,
 			struct cmdq_task, list_entry);
 	if (next_task)
-		writel(next_task->pa_base >> cmdq->pdata->shift,
+		writel(cmdq_convert_gce_addr(next_task->pa_base, cmdq->pdata),
 		       thread->base + CMDQ_THR_CURR_ADDR);
 	cmdq_thread_resume(thread);
 }
-- 
2.43.0


