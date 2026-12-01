Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93ADF606A320
	for <linux-mediatek@archiver.kernel.org>; Tue,  1 Dec 2026 11:28:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WARor0a4;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=XRfk89zG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2GOH8dEQeJKH83sYnDX+7Q1+pESVzatPRzHzpWq6+BU=; b=WARor0a4czN67Fg6g9qvclKc8L
	eS8px4Xiz+XffrwWkIHGu3aoBG/++r09eIL6djIrcZbC7uUg9P4xYQn09WDZTEpdJ+J1c+2urmHBD
	Dw/zzdonXEH1XBqAnugowDhd8U1mo3N7tCoRSvtGj+RAHq6kF22A2gezo1Y9RaV14nQV7RZ2IeW4n
	IqIGL3fZYv7yrXcpqjv1Nyg/O3m8LNbX66TPF3HwsF5Wb4Q6u2um4Bg2GKNC4EvETgAlHBw1MkbBm
	/+Np2q9FkFMtrYeZs+lRBed871GxqO0+NdrILXJpQ0mzxjPKo+EiurEBhdpcpwU2gu42tffA2RIHF
	DurJRjgg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYM2G-00000007aVx-3IUC;
	Tue, 01 Dec 2026 11:28:45 +0000
Received: from mailgw01.mediatek.com ([216.200.240.184])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYM0y-00000007Zs5-1qT8;
	Tue, 01 Dec 2026 11:27:26 +0000
X-UUID: 261c733aed7a11f1a36277631523a8d6-20261201
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=2GOH8dEQeJKH83sYnDX+7Q1+pESVzatPRzHzpWq6+BU=;
	b=XRfk89zGbKvVEmzoKKlJrBlRvJPK9WEM3VElpznsmxv/wGxvNRQP9s5Ys1ITriP5FiuF5IkFrmuuaPw036Igrj0ARSO42GvvErTk4l+/0t4oTKqNWObASVOn+jGgDmmZoJYNcaMKSiKW4h3vioP7nbgtGzlp+YFi4sACOqOdi64=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.21,REQID:d8d7f6d9-555c-4731-b1ae-ecec0375697a,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:1,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:1
X-CID-META: VersionHash:b0318ac,CLOUDID:3aed4f1a-ae4c-4a2b-b1c4-72e411efd0c9,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|836|865|888|898,TC:-5,Content:0|15|5
	0|99,EDM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0
	,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 261c733aed7a11f1a36277631523a8d6-20261201
Received: from mtkmbs10n1.mediatek.inc [(172.21.101.34)] by mailgw01.mediatek.com
	(envelope-from <jason-jh.lin@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 327433663; Tue, 01 Dec 2026 04:27:10 -0700
Received: from mtkmbs13n1.mediatek.inc (172.21.101.193) by
 MTKMBS14N1.mediatek.inc (172.21.101.75) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 1 Dec 2026 19:27:07 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs13n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Tue, 1 Dec 2026 19:27:07 +0800
From: Jason-JH Lin <jason-jh.lin@mediatek.com>
To: Jassi Brar <jassisinghbrar@gmail.com>, Chun-Kuang Hu
	<chunkuang.hu@kernel.org>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>
Subject: [PATCH 2/2] mailbox: mtk-cmdq: Wait for GCE to take the chained jump
Date: Tue, 1 Dec 2026 19:26:11 +0800
Message-ID: <20261201112707.644513-3-jason-jh.lin@mediatek.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261201112707.644513-1-jason-jh.lin@mediatek.com>
References: <20261201112707.644513-1-jason-jh.lin@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_032719_330670_AF0A63A5 
X-CRM114-Status: GOOD (  18.50  )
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
Cc: Project_Global_Chrome_Upstream_Group@mediatek.com, Zi-Hao Huang <zi-hao.huang@mediatek.com>, Jason-JH Lin <jason-jh.lin@mediatek.com>, linux-kernel@vger.kernel.org, Olivia Wen <olivia.wen@mediatek.com>, Paul-PL Chen <paul-pl.chen@mediatek.com>, linux-mediatek@lists.infradead.org, Chen-yu Tsai <wenst@chromium.org>, Matthias Brugger <matthias.bgg@gmail.com>, linux-arm-kernel@lists.infradead.org
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Olivia Wen <olivia.wen@mediatek.com>

When a client queues a task on a GCE thread that is still running, the
driver turns the last instruction of the previous task into a jump to
the new one. On the done interrupt, a task is treated as finished as
soon as the thread PC reaches that last instruction, before GCE has
executed the jump.

GCE may still be waiting to fetch the jump when the interrupt is
handled. If the client frees the finished task's buffer in its
callback, GCE then fetches the jump from an unmapped buffer and stops
with an SMMU read fault, and the following tasks are reported as done
although they never ran.

Before completing a task whose PC sits on its trailing jump, poll the
thread PC for up to 20 us until GCE moves past the jump. On timeout,
suspend the thread and move the PC to the next task instead of only
reporting an error. If the task is the last queued one, keep the
thread suspended until the irq handler disables it.

Signed-off-by: Olivia Wen <olivia.wen@mediatek.com>
Signed-off-by: Jason-jh Lin <jason-jh.lin@mediatek.com>
---
 drivers/mailbox/mtk-cmdq-mailbox.c | 48 ++++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/drivers/mailbox/mtk-cmdq-mailbox.c b/drivers/mailbox/mtk-cmdq-mailbox.c
index 191122b4c94f..bff8386fe5f8 100644
--- a/drivers/mailbox/mtk-cmdq-mailbox.c
+++ b/drivers/mailbox/mtk-cmdq-mailbox.c
@@ -305,6 +305,50 @@ static void cmdq_task_handle_error(struct cmdq_task *task)
 	cmdq_thread_resume(thread);
 }
 
+/*
+ * The thread PC (@gce_addr) sits on the trailing JUMP of @task. GCE may not have fetched
+ * that JUMP yet, so make sure the PC leaves @task's buffer before the client is allowed
+ * to free it in its callback.
+ */
+static void cmdq_thread_wait_jump(struct cmdq *cmdq, struct cmdq_thread *thread,
+				  struct cmdq_task *task, u32 gce_addr)
+{
+	struct cmdq_task *next_task;
+	u32 pc;
+	dma_addr_t pa;
+
+	/* A suspended thread (e.g. during shutdown) does not fetch anything */
+	if (readl(thread->base + CMDQ_THR_CURR_STATUS) & CMDQ_THR_STATUS_SUSPENDED)
+		return;
+
+	if (!readl_poll_timeout_atomic(thread->base + CMDQ_THR_CURR_ADDR,
+				       pc, pc != gce_addr, 1, 20))
+		return;
+
+	/* GCE did not take the JUMP in time, stop it and take the JUMP for it */
+	WARN_ON(cmdq_thread_suspend(cmdq, thread) < 0);
+	if (readl(thread->base + CMDQ_THR_CURR_ADDR) != gce_addr) {
+		cmdq_thread_resume(thread);
+		return;
+	}
+
+	pa = cmdq_revert_gce_addr(pc, cmdq->pdata);
+	dev_err_ratelimited(cmdq->mbox.dev, "GCE thread 0x%x: PC = %pad not jumping after EOC\n",
+			    (u32)(thread->base - cmdq->base), &pa);
+
+	/*
+	 * For the last task, keep the thread suspended. It is disabled once
+	 * the task list becomes empty at the end of the irq handler.
+	 */
+	if (list_is_last(&task->list_entry, &thread->task_busy_list))
+		return;
+
+	next_task = list_next_entry(task, list_entry);
+	writel(cmdq_convert_gce_addr(next_task->pa_base, cmdq->pdata),
+	       thread->base + CMDQ_THR_CURR_ADDR);
+	cmdq_thread_resume(thread);
+}
+
 static void cmdq_thread_irq_handler(struct cmdq *cmdq,
 				    struct cmdq_thread *thread)
 {
@@ -342,6 +386,10 @@ static void cmdq_thread_irq_handler(struct cmdq *cmdq,
 			curr_task = task;
 
 		if (!curr_task || curr_pa == task_end_pa - CMDQ_INST_SIZE) {
+			/* PC is on the trailing JUMP of this task */
+			if (curr_task)
+				cmdq_thread_wait_jump(cmdq, thread, task, gce_addr);
+
 			cmdq_task_exec_done(task, 0);
 			kfree(task);
 		} else if (err) {
-- 
2.43.0


