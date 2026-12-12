Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91D99606A327
	for <linux-mediatek@archiver.kernel.org>; Sat, 12 Dec 2026 09:30:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eLPzqPVY;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=KlwFuBZs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=baoIfREEdQPqTo4PuTXLdUUNXqfJapSVuBGV9OClaSo=; b=eLPzqPVYr/6C5RTxGyRprvBnIR
	BImTdU+eI5oXtSBZeWHkJuH0/JRLFwmEwfHqDazcRaWnZPVDkekM1XvYrv2R2ygDZCXmxPh9WLSL4
	bW0Wvl4uTgRA7pkKgwwDjZ8oGSazJ4D9b7ql+RgwF+v2Vv1fyqZJU/gKXNN7O2FIMiUpEjPYb1E0K
	hsKFdePvaIq33/qg44NHvj8q26HqYl73VdAjBUPtqGWZ6UlovbKaMJ6tUYro/xxS5fYQ3uMilKrw5
	OU09fRg0/4l6emyOECyOQQ7bL+33gZfCDGSQWMieSROL9Y08FvWHlkITfuvzsiv0eahgzaTYwMOjf
	gCidM/ug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcJQc-00000002le1-3lpv;
	Sat, 12 Dec 2026 09:30:07 +0000
Received: from mail-m155101.qiye.163.com ([101.71.155.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcJQZ-00000002lbv-36RD;
	Sat, 12 Dec 2026 09:30:05 +0000
Received: from PKU.. (unknown [223.104.3.225])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ad95641;
	Sat, 12 Dec 2026 17:30:00 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Hao Jiang <haojiang@stu.pku.edu.cn>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH] ASoC: mediatek: mtk-btcvsd: disable the IRQ before unmapping
Date: Sat, 12 Dec 2026 17:29:59 +0800
Message-Id: <20261212092959.2753731-1-haojiang@stu.pku.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa269967ed003a1kunm60d035511111da
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCHUtOVkNPSB9KQhhPTh9DSFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVSktPVUhVSUlOWVdZFhoPEhUdFFlBWU9LSFVKS0hKT0
	hMVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=KlwFuBZsDsjVw0NQNp2eDhakv6XipvnE7tHmMK3I8+Ba+rmloXkDrxblXByeXbJomaB7rmX/lB2+f4fC/8gD/XJAhIieAflTWobmrqzpMIz1GEPs1ARdzIGZvgi5sh7WtdJGsCRYmDnLPgjq46tnVvpQ2EFtPxASkwZlD0/KD8M=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=baoIfREEdQPqTo4PuTXLdUUNXqfJapSVuBGV9OClaSo=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_013004_074734_A9BBDBD6 
X-CRM114-Status: GOOD (  17.09  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mtk_btcvsd_snd_remove() unmaps bt_pkv_base and bt_sram_bank2_base while
the interrupt handler registered by mtk_btcvsd_snd_probe() is still
installed.  The handler is requested with devm_request_irq(), so it is
only released by devres_release_all() after remove() returns.  An
interrupt delivered in that window enters mtk_btcvsd_snd_irq_handler();
on the idle path it jumps to irq_handler_exit and runs
"*bt->bt_reg_ctl &= ~BT_CVSD_CLEAR", where bt_reg_ctl is
bt_pkv_base + cvsd_packet_indicator.  bt_pkv_base has already been
unmapped, so the read-modify-write faults.

The same ordering exists in the probe rollback paths.  Once
devm_request_irq() has succeeded, a later failure jumps to the
unmap_bank2_err or unmap_pkv_err label, which iounmap() the mappings
while the handler is still installed.  Both rollback branches disable
the interrupt before either mapping is dropped: the unmap_bank2_err
branch disables it and then jumps to the common unmap_pkv path, and the
unmap_pkv_err branch disables it before falling through, so the
interrupt is disabled exactly once per path.

The failure was reproduced on Linux 7.4-rc6 (292ac9b693fa) with the
unmodified mtk-btcvsd module, using a stub platform device that
provides the DT, MMIO and IRQ environment, and an injected interrupt
while the window between iounmap() and devres_release_all() was
widened.  The fault address is bt->bt_reg_ctl, i.e. bt_pkv_base plus
the DT-provided cvsd_packet_indicator offset (0x28 in this setup), and
the faulting instruction is the "andl" that implements the
read-modify-write at mtk-btcvsd.c line 629; an excerpt is included
below.  The same failure reproduces on current mainline (07aa4b02beee),
where mtk-btcvsd.c is byte-identical to 7.4-rc6.

Stop the interrupt before unmapping: call disable_irq(btcvsd->irq_id)
at the beginning of mtk_btcvsd_snd_remove(), before the two iounmap()
calls, and in both probe rollback paths before either mapping is
dropped.
btcvsd->irq_id is the value returned by platform_get_irq() for the
devm_request_irq() call in the same probe.  The IRQ keeps being owned by
devm_request_irq() and is released by devres_release_all() after the
driver returns; disable_irq() keeps mtk_btcvsd_snd_irq_handler() from
being invoked in the meantime and waits for a handler that is already
running.  The handler can then no longer touch the unmapped registers,
and no explicit free_irq() is needed.


Fixes: 4bd8597dc36c ("ASoC: mediatek: add btcvsd driver")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa) with CONFIG_KASAN=y,
CONFIG_KASAN_VMALLOC=y and CONFIG_DEBUG_SHIRQ=y. Without the patch the
unmodified module reports the page fault below in 3 of 3 runs; with
disable_irq() in place, the same interrupt delivery in the same iounmap()
window produces no fault, no oops and no handler frame in 1 of 1 run
with this version, while the fake interrupt is still delivered every few
milliseconds inside the window (it is discarded because the IRQ is
disabled).


Note: the probe rollback change is compile-tested and reviewed against
the source only: the stub device always completes probe successfully, so
that path cannot be exercised in the test environment.  The QEMU runs
above cover the remove() window.

Frames marked [test_env] in the reports below are from the test helper
module that models the missing hardware; they are not part of the driver
under test.

[    9.945836] mtk-btcvsd-snd mtk-btcvsd-snd: mtk_btcvsd_snd_irq_handler(), in idle state: rx->state: 0, tx->state: 0
[    9.946082] BUG: unable to handle page fault for address: ffffc90000045028
[    9.968165] #PF: supervisor write access in kernel mode
[    9.968628] #PF: error_code(0x0002) - not-present page
[    9.969082] PGD 10003067 P4D 10003067 PUD 101df067 PMD 101f4067 PTE 0
[    9.969656] Oops: Oops: 0002 [#1] SMP KASAN NOPTI
[    9.972165] RIP: 0010:mtk_btcvsd_snd_irq_handler+0x250/0xbf0 [mtk_btcvsd]
[    9.979158] CR2: ffffc90000045028 CR3: 000000000beee003 CR4: 0000000000370ef0
[    9.979784] Call Trace:
[    9.980694]  ? __pfx_mtk_btcvsd_snd_irq_handler+0x10/0x10 [mtk_btcvsd]
[    9.981269]  __handle_irq_event_percpu+0x110/0x430
[    9.982560]  handle_irq_event+0x54/0xc0
[    9.982908]  handle_simple_irq+0xda/0x100
[    9.983616]  inject_kthread+0x60/0xa0 [test_env]

 sound/soc/mediatek/common/mtk-btcvsd.c |    7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/sound/soc/mediatek/common/mtk-btcvsd.c b/sound/soc/mediatek/common/mtk-btcvsd.c
index 19329dd7c..89114f205 100644
--- a/sound/soc/mediatek/common/mtk-btcvsd.c
+++ b/sound/soc/mediatek/common/mtk-btcvsd.c
@@ -1363,8 +1363,12 @@ static int mtk_btcvsd_snd_probe(struct platform_device *pdev)
 	return 0;
 
 unmap_bank2_err:
+	disable_irq(btcvsd->irq_id);
 	iounmap(btcvsd->bt_sram_bank2_base);
+	goto unmap_pkv;
 unmap_pkv_err:
+	disable_irq(btcvsd->irq_id);
+unmap_pkv:
 	iounmap(btcvsd->bt_pkv_base);
 	return ret;
 }
@@ -1373,6 +1377,9 @@ static void mtk_btcvsd_snd_remove(struct platform_device *pdev)
 {
 	struct mtk_btcvsd_snd *btcvsd = dev_get_drvdata(&pdev->dev);
 
+	if (btcvsd->irq_id > 0)
+		disable_irq(btcvsd->irq_id);
+
 	iounmap(btcvsd->bt_pkv_base);
 	iounmap(btcvsd->bt_sram_bank2_base);
 }

-- 
2.34.1

