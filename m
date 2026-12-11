Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1B33606A691
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 13:27:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XmCKr8SA;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Ab/ZCSaq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=5tvhNJ84kjtpz4z9q0Gz3Rp94ZcL2v35CRfYpddPFoI=; b=XmCKr8SAVL25UDPeLVLdYO5HNt
	nwOfpBvHnAzCJCzEC3i36LAYOk+ztHvnFJKCPAQEIOu15spUrNedGWFv387NgdBRDeJhzHMNhwm23
	v+kxi5r8H+lxs9LPOxtXO+ibyLwpKwl3X6lUBe7VhOixfocK9Y+HmPWPV9+DTHXr1CnhLvEalOkH0
	6Vcbhp43Wx91kKx+VuodxWBeMvUVva7m/g8E42NmDM86mi5/AXUYmxMcIA6dR1UzJ7AA6gFeXH4pU
	9tG51IQrCRuhPyGeMZjcFIBr1DB4Z8ZK0N5VzYk4qnPBZvXcFaUMFv3FPD8934bOpoyYsUE+I8RKp
	0AJ+4MDg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0fF-00000000nsy-1xdz;
	Fri, 11 Dec 2026 13:27:57 +0000
Received: from mail-m49197.qiye.163.com ([45.254.49.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0fC-00000000nq3-3TZr;
	Fri, 11 Dec 2026 13:27:56 +0000
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 709d029bb;
	Fri, 11 Dec 2026 21:27:50 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	linux-gpio@vger.kernel.org
Cc: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] gpio: mt7621: install chained handler after probing the banks
Date: Fri, 11 Dec 2026 21:27:48 +0800
Message-ID: <20261211132749.1379614-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa26549e33203a1kunm9bbb8584def0e
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCSh8ZVhoYTBpNGkNJTEoaTlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=Ab/ZCSaq3Cfn8oe0SRCYbip1y+I3j2IlrNqagn9mfmRLJ/Cpah1VgGN7nmpRFU/7RWd0VrRT1/binTtaNRpECBHLH+BSCFeHlM4/s78SqGZq6ausj3IrljmEwR6HY8Qd5KCeOjQKHZo0JOO/sKHVU8GWrNW9x4EHEPp+xWGkLIU=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=5tvhNJ84kjtpz4z9q0Gz3Rp94ZcL2v35CRfYpddPFoI=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_052755_263310_16DD4D6B 
X-CRM114-Status: GOOD (  11.67  )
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

mt7621_gpio_probe() installs mt7621_gpio_irq_handler as the chained
handler of the parent interrupt before mt7621_gpio_bank_probe() fills
in bank->parent_priv for the three banks. If the parent interrupt
fires in that window, mt7621_gpio_irq_bank_handler() dereferences the
NULL parent_priv and the kernel crashes in hardirq context.

Keep creating the IRQ domain before the GPIO chips are registered,
but install the chained handler only after all banks have been
initialized.

The crash seen when the parent interrupt arrives during the window:

 BUG: KASAN: null-ptr-deref in mt7621_gpio_irq_handler+0x95/0x2a0
 Read of size 8 at addr 0000000000000010 by task swapper/1
 Call Trace:
  <IRQ>
  kasan_report+0x96/0xd0
  mt7621_gpio_irq_handler+0x95/0x2a0 [gpio_mt7621_ev]
  handle_irq_desc+0x60/0x80
  irq_work_single+0x94/0x110

Fixes: 0e024f58291d ("gpio: mt7621: be sure IRQ domain is created before exposing GPIO chips")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/gpio/gpio-mt7621.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

Tested on a v7.3 kernel (x86_64, KASAN + LOCKDEP) with the unmodified
driver built as a module and bound to a stub platform device (virtual
parent IRQ, memmap register page). Injecting the parent interrupt
between irq_set_chained_handler_and_data() and the bank setup
dereferences the NULL parent_priv in mt7621_gpio_irq_bank_handler()
(3/3 runs); with this change applied all three banks are initialized
before the handler is installed and the same PoC produces no warning.
Both builds are clean with W=1; checkpatch --strict passes.

diff --git a/drivers/gpio/gpio-mt7621.c b/drivers/gpio/gpio-mt7621.c
index e6a7f98656c8..2220649a7c18 100644
--- a/drivers/gpio/gpio-mt7621.c
+++ b/drivers/gpio/gpio-mt7621.c
@@ -359,10 +359,6 @@ mt7621_gpio_irq_setup(struct platform_device *pdev,
 		return -ENXIO;
 	}
 
-	irq_set_chained_handler_and_data(priv->gpio_irq,
-					 mt7621_gpio_irq_handler, priv);
-	irq_set_status_flags(priv->gpio_irq, IRQ_DISABLE_UNLAZY);
-
 	return 0;
 }
 
@@ -482,6 +478,12 @@ mt7621_gpio_probe(struct platform_device *pdev)
 			return ret;
 	}
 
+	if (mtk->gpio_irq > 0) {
+		irq_set_chained_handler_and_data(mtk->gpio_irq,
+						 mt7621_gpio_irq_handler, mtk);
+		irq_set_status_flags(mtk->gpio_irq, IRQ_DISABLE_UNLAZY);
+	}
+
 	return 0;
 }
 

