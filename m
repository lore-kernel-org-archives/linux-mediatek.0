Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B68B606A320
	for <linux-mediatek@archiver.kernel.org>; Mon, 30 Nov 2026 16:49:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MI0LbcS7;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LcMzM3+b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=RNMXWNmxNuz5T2Ew69NhYfU762eYXtWv+VyA/Iv9al0=; b=MI0LbcS7nGFgP7rHNbfcLSVnDV
	tvYEmSmH0v6EDE+iLGxIwZtKmWlzKjymjLOWj4cyYve9SOihY/hiLX7O2BmUGhJhFjZpi6Vwb6lEu
	J32AnZ12EHo43LkavLvGnovMo5h1wVD3m4f6FRZTpDs2Sivs2r5lmK+B4qpkYO1+Rgn5kyoTVBAi+
	8WXe7pzJoOt3jZKqyhsdVWsyBmcKpZgQcqZ7QsvjrwgnCFpU72SyoQoUcHg/Wwcp4l8xQgkR3mAWb
	xo3Lh8Ol2q2rIRJnbFUjRpgkTidv3un0QXKvSijpLkcerGj2ODI1Ev/cxTdhQw5xc3UYo6qshqMbb
	bAL6MHrQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY4Yz-00000005KOn-3pJA;
	Mon, 30 Nov 2026 16:49:13 +0000
Received: from mail-oo2-x02.google.com ([2607:f8b0:4864:31::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY4Yx-00000005KO2-0tia
	for linux-mediatek@lists.infradead.org;
	Mon, 30 Nov 2026 16:49:12 +0000
Received: by mail-oo2-x02.google.com with SMTP id 46e09a7af769-862a50e0f92so1768256a34.1
        for <linux-mediatek@lists.infradead.org>; Mon, 30 Nov 2026 08:49:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796057350; x=1796662150; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RNMXWNmxNuz5T2Ew69NhYfU762eYXtWv+VyA/Iv9al0=;
        b=LcMzM3+b5EFK27vlp27kjS1qIvhPi0+95zqf6VlD57fW43rqFWnmfjQyJayMGNJD36
         GyzxApKR18qY9ZzfJZlO5z0V13IrE1irvftmfm6bIXQn/YDmgD9PRSwnqrfMjGAnpnOk
         UoCFZwZ/2iPog9SjPLXLjfI/K/FXLPOaNKHse0LSApeGU7580F6V6sXQgadH10bWSfII
         r/t8z9PCV5LkyHzVWJcrAJlw+IuG0C4nl3laPBYFmc+paLrgoRBaO77ue+regFqGyRsI
         jF98f1+B921s5iXFcE4hoc7QWFGypuAmXP5UbaHj70goTarK3JQamVhN5u7hiVQ+8122
         FCmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057350; x=1796662150;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=RNMXWNmxNuz5T2Ew69NhYfU762eYXtWv+VyA/Iv9al0=;
        b=LZur8pqt7tbzIyP1mk/NLD3P78K51019EbtQlN+KzZu12OQulbuPi6WBNvFHjh8+Jp
         vp6o5ge/Qg6G0yqSwU5SYworYTFJY+xV2pRgWbw9HB3LAD0WOgMyQE/6F9qYkVLFfSu0
         lKsueHZ7+Ak+EvhKLjbjkDP3rsOCuOsOSGxBr2gj5X9SY7GhY3B39398y4kVg/2vYUd+
         BUzaIuEILugKHZDKe2xDnKaj10uKfOkNA6OScfMslJOfZ5rJ7lm76aDOk91TRaR6VNaJ
         Iklb2HnVVMEMmPRvN3wNW+trFg5vKDGwEcuZOzUHnnByIO7gXYh3xhJMNUKdACIDNZm3
         CRDQ==
X-Forwarded-Encrypted: i=1; AL+hErEqyZp9ZM6Rsacfts1n1sK6p/UVy7uUXCX14E68gk5MaYTNMznJRWwTPS4/30YJlrvypPxcUXKVqZGbCCiE1g==@lists.infradead.org
X-Gm-Message-State: APuU4Z9Z/u6j1Y8F57lhvQRHTv8lE9HcwsI/GxAHkJ3zKbc6nFdnL/TY
	bCt2U5qF4PgmYrtr25XjLo9JzYQwhnwfMOJ4VEo8HUJSCmCWDKb/wews
X-Gm-Gg: AZFdTZeLHrFbSDEJHkGQh7/WX9/zsn2MZxxxTOXoIEpdR2BUR8egwfAZ5wiOnGJ0h/s
	ZkqeqcwoKNX21QDAnrMfcLRQdmbc1+OaORVk8jF/b4yDFIwLlSMbMHC1j69g9qK7w0F2N1FgUR0
	yzKCEkjoT/UunNdMEWnUdpR4r6Ex8Hc6fLA87Ks4HrO8eBFePszY9q78tefwP/lfcHRwMaxGfBL
	NGn30+cuvx9YQ6S/51/Cc8J5Lo094ksmyKrL/k2hmFqFq6jGYvEK/oVCLSUeiHhnTnRHM2GuXWi
	tVTif+yKXHoOBMh/vpenHXBrZzwnd8W3NhQ8e+x1Ta0ZkmjIlreeS/jYGfsh8e71Z8dcHreOHIf
	l5LI3dlZRlxc0inNAWiVkPXC53dxk4AEOT6Srn0RI0CVpijZyEWx9NJUkmoR56KdngjRIH9YIRI
	G+maOes/3135v7wBu/2BWSEmNw5k8ZABRBcLm2eNwWf5KU4F8FfOIrW/48EbycvjQ3UNAcI3IxH
	5BMtaGHOZf0zMb3FguyHi0HxrsYSlUo9kgiJKUpmsPzdcSOysslvvs63+TYlGaMX6zn/NIgJ6Rc
	JqCEzs/MF+My0wXU6NLqHXoWUXwPnoqMWJvV074R7psfsyQ/PRh36+agp9FHKgs84ytw9HaTdnB
	o4nuwQipRc9R1gA5PiTtn65dpjUIBAg6TBWQQBZ5y
X-Received: by 2002:a05:6820:61a:b0:71b:7bd3:8a77 with SMTP id 006d021491bc7-71b7bd39bc9mr14764508eaf.6.1796057349576;
        Mon, 30 Nov 2026 08:49:09 -0800 (PST)
Received: from [10.10.18.223] (wsip-64-207-253-118.tu.ok.cox.net. [64.207.253.118])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8631682200esm23292927a34.2.2026.11.30.08.49.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:49:09 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Mon, 30 Nov 2026 10:48:56 -0600
Subject: [PATCH RESEND] usb: mtu3: keep interrupts disabled in gadget
 completion callbacks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-usb-mtu3-callbacks-irqs-off-v1-1-b3180defb60c@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/43NsQ6CMBRA0V9p3swzthBqmBxkddDRMLSlhRcL1
 RaIhvDvJnyB803OXSHZSDZBxVaIdqFEYYSK8YyB6dXYWaQWKgbiKErOhcA5aRymOUejvNfKPBN
 SfCcMzqHk2mktbFs4AxmDV7SOPrv+gFt9r68XaDIGPaUpxO8+Xfhe//IXjhyFlHmudSlPpjh3g
 yJ/MGGAZtu2H4eh7yTOAAAA
X-Change-ID: 20261122-usb-mtu3-callbacks-irqs-off-71bfbb2ed4fc
To: Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Ryan Brue <ryanbrue.dev@gmail.com>
Cc: linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796057348; l=3647;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=kdZZNPa/7PvZYol4puGrZtk6KiDRyUW9WxXWIjMOf3I=;
 b=hOL8IS14cFqk8bripNJCmIl6ECyB0EJDV1AU7nGi8tkQpo+t3DJCSFghxSE6GTBu0JjyScEWP
 L+oCb5MDS46ClzlPUBb0s0XWFn8Fc0gNcJ5SowEL/VLqsh5i2mngzZd
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_084911_256276_B63DB861 
X-CRM114-Status: GOOD (  16.12  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 625dd9076e35 ("usb: mtu3: don't run gadget completion callbacks
with interrupts disabled") made the threaded mtu3_irq() take mtu->lock
with spin_lock_bh(). mtu3_req_complete() drops the lock with a plain
spin_unlock() around usb_gadget_giveback_request(), so the gadget
function's completion callback now runs with interrupts enabled.

That breaks the gadget API, struct usb_request's @complete "will always
be called with interrupts disabled". u_serial's console relies on it:
gs_console_complete_out() takes cons->lock with spin_lock(), and
gs_console_write() takes the same lock with spin_lock_irqsave() from
printk, which can then interrupt the callback on the same CPU while it
holds the lock.

Keep spin_lock_irqsave() in mtu3_irq() and disable bottom halves around
it instead, as dwc3 does in commit 84918a89d6ef ("usb: dwc3: gadget: Let
the interrupt handler disable bottom halves."). netif_rx() then finds
softirqs disabled and leaves them alone, the completion callbacks run
with interrupts disabled again, and the softirq netif_rx() raises runs
at local_bh_enable(), once the lock is dropped and interrupts are on.

Tested on an MT8173 tablet with PROVE_LOCKING, copying a 21 MB file over
USB ethernet three times per arm: with spin_lock_bh(), all 8,333 completion
callbacks ran with interrupts enabled; with this change, none of about
16,000 did, with no lockdep report and every copy intact.

Fixes: 625dd9076e35 ("usb: mtu3: don't run gadget completion callbacks with interrupts disabled")
Cc: stable@kernel.org
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
Greg, this is a resend of the patch I posted on 2026-11-22 [1], unchanged
apart from the base, which is now v7.4-rc5.

It fixes 625dd9076e35 ("usb: mtu3: don't run gadget completion callbacks
with interrupts disabled"), which is in v7.4-rc5 and tagged for stable.
That commit is v1 of my mtu3 callbacks fix, the one I asked you on
2026-11-03 not to apply: with spin_lock_bh() the gadget completion
callbacks run with interrupts enabled, which the gadget API rules out.
v2 [2] got no reply, so this is v2's change as a fix on top of
625dd9076e35; the resulting mtu3_irq() is the same as v2's.

Could it go in for 7.4, so that stable picks up both together?

My bad for the original error in v1.

[1] https://lore.kernel.org/all/20261122-usb-mtu3-callbacks-irqs-off-v1-1-27733bb678c4@gmail.com/
[2] https://lore.kernel.org/all/20261104-usb-mtu3-gadget-completion-callback-fix-v2-1-2769533a39cb@gmail.com/
---
 drivers/usb/mtu3/mtu3_core.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/mtu3/mtu3_core.c b/drivers/usb/mtu3/mtu3_core.c
index fc274646fcde..f6677f58dd1f 100644
--- a/drivers/usb/mtu3/mtu3_core.c
+++ b/drivers/usb/mtu3/mtu3_core.c
@@ -790,9 +790,11 @@ static irqreturn_t mtu3_u2_common_isr(struct mtu3 *mtu)
 static irqreturn_t mtu3_irq(int irq, void *data)
 {
 	struct mtu3 *mtu = (struct mtu3 *)data;
+	unsigned long flags;
 	u32 level1;
 
-	spin_lock_bh(&mtu->lock);
+	local_bh_disable();
+	spin_lock_irqsave(&mtu->lock, flags);
 
 	/* U3D_LV1ISR is RU */
 	level1 = mtu3_readl(mtu->mac_base, U3D_LV1ISR);
@@ -813,7 +815,8 @@ static irqreturn_t mtu3_irq(int irq, void *data)
 	if (level1 & QMU_INTR)
 		mtu3_qmu_isr(mtu);
 
-	spin_unlock_bh(&mtu->lock);
+	spin_unlock_irqrestore(&mtu->lock, flags);
+	local_bh_enable();
 
 	return IRQ_HANDLED;
 }

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261122-usb-mtu3-callbacks-irqs-off-71bfbb2ed4fc

Best regards,
-- 
Ryan Brue <ryanbrue.dev@gmail.com>


