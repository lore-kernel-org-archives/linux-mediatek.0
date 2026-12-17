Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE42C606A686
	for <linux-mediatek@archiver.kernel.org>; Thu, 17 Dec 2026 19:30:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VIaAtI4g;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z55WirJx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kZfuq7u5LKm35IwPjHDE38OFnX4nNLokQEkgUdtbhWw=; b=VIaAtI4g2o4E19
	4q6lY53kAmUYLDO7e3CEnllS0ZRbepO8JuJnyMG2c0mVKUAtUPDcOlC3eXLQDRqbk9AG89F8LmxPj
	GST6KvNjSQMRm607F+1oox2kMUBTOB0ei/afhWqArp3J0nyRT3iHptIiecElQ88LkrPK5ITd0ShGQ
	uEAGTCSSILhjr/kIlvExXptoGf/yVk+TCvz3ReZ73Nz6OxDLIb/2LXjf2DyVOf7roUZHUvZ5Faker
	DuKl42Ccx5f+3rL6DogoM4r3OyVdOac4B/1Pg5fYSP+rfH0apvUo5PFEjG/Mw9V70ValWUOedoAg8
	iIKa8qw2D+0A4u2du4MQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHB0-00000000Fr2-1RH4;
	Thu, 17 Dec 2026 19:30:06 +0000
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHAu-00000000Fkp-41B4
	for linux-mediatek@lists.infradead.org;
	Thu, 17 Dec 2026 19:30:04 +0000
Received: by mail-ej1-x631.google.com with SMTP id a640c23a62f3a-c559e9bf774so162353066b.2
        for <linux-mediatek@lists.infradead.org>; Thu, 17 Dec 2026 11:30:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797535799; x=1798140599; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kZfuq7u5LKm35IwPjHDE38OFnX4nNLokQEkgUdtbhWw=;
        b=Z55WirJxG5RO4sayPW3NWeR9fSvGM3Qb1M3k7PLoGQ1OYXQeWZhifpOBPiwZtcAoGU
         VQxvLo11tiuxxsT5AuHFYN/ez3MmaTwpaE1c7/vU90wSqk1bHcfu7v8OqjTG3VpLPMGA
         JpV8zVJ6FhElPN9iPSIH7CaNR4vBJAoFxwR53ZLymoYCSuj7yTUiH2y0RtdOcnM4Fvvr
         HuqArvOSaWsG0fFv2h8mh5yAOln7BM9bKRKU8ackinG7a2FX7JkG8Wd/1Z6zbP9lJUOA
         bOcbWhu7eI+OyvqVM6TIwhYnpuwIzEb1Sxq11nW+Y+XLjuNv/exgQCtv1S/B9uOplp0w
         OWwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535799; x=1798140599;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kZfuq7u5LKm35IwPjHDE38OFnX4nNLokQEkgUdtbhWw=;
        b=uO7msuTm55Ms5LJfBxCvV2IHe788WkerovPMMODBzDeCOISoOlplcsmUJJqWwRZGgH
         aCANLnYKdmOjP0DRPwtFwEBSuTkT+zJTv9UwEQaV/rzJQBpaUyX2yNBNtr5qLPwDWIkZ
         nORjksAvYsnM8UItI+OwyphNSkpUOtRDMwBqHSXQlTQhPkAJqBvbLIkpaKA0yUPTCgv2
         GItd4DQCT9u5USDOEm0A/w1RGav6797OgTGEOjq4FLkPv81IMTfnMLIaeZCO40BGzDN5
         cXNZWVfBkc5GkuXNkjAXrZOxR9qfGfL89YzHLW00vtPU8sH0MkhouhWfzHYPp5MFC6pt
         0whQ==
X-Forwarded-Encrypted: i=1; AL+hErGlB9EwmNvCg67zFHke86oxzyuYhYnyMAl0JqNpwCmG2/+Sk1b4oHIIQTi13gocGL5GSP39C3KN4l783L4ksw==@lists.infradead.org
X-Gm-Message-State: AB4q+uHZZrDfV7po+VEM3IHKdOFdrjUgwus2ijOYDGWswTUr+28UQynl
	FY5IHjzHlzvoRvDKoyUZtY83qpQer3QwkDAp2f2BL3r551m5giPJO+ke
X-Gm-Gg: AZFdTZfzc744KHVppRaY76B0XWfu6wQbRv3iVxzgNx5zu37N1P5lJ5E2NqFBe7Zm/Bj
	r+zvukYOYTXx//XDjZ8viWE1/WJCDQr83yiNPaIlzRJ0uMr6jOqa9Cq+CGutBc2F2jrrnOWSkTo
	uhXGZv5mDWN0b15gXErcL3t9JekCbaH1VYya/aEP3LSbmcc9StPtRaIXeds8PhELzvHx0g0Vu2D
	XR71wHAsmuyW1VP1is1sDdD3VRfBA18SXlWsPJgvjclyeO/1DVY1Vu3fXgaOI7gfiEaJgJz63lI
	AH48tfzkQclaoCFJyN8aXPU+dN7nDJdPEm9QRYMf6s2lJQMjTa2iJ1x1bZ9M9mXFioILVJMaYOB
	AZ0MeVvIvhPaFP9xhMIdH622MDS+GSaWCDOP1b+AAJNAVHdElj421enMS1S4wfW8LI3Cj1GY+wJ
	a8lYqJG3wn8OFwPXKY0dhbUKQfUhhurefmEdR5pYVvr/Jwuu62KW+qXlh/GJl89UxBbl3oID2+p
	NPCFSRqfyYmGQAtf5yyMxx1Tf7fEtHkol+g6vyycfsb3mMvUCweI0P9yjlNwjVmT8lb13cMCp+I
	mGKgvfL5fq8Ttg/zw8SLUFQl6Px6Af2UUrACIlWLHXBC7n+ptoeyWUKRI6n6iK6VbUh++UypZxW
	CUT2rP4KzkROSS07MIregsORFvCUapf4P/uJ6ExSwv/Wvt67C+7f3sP3KdYkAeQ==
X-Received: by 2002:a17:906:4fd3:b0:c50:8ff9:4f40 with SMTP id a640c23a62f3a-c56a3569ed2mr208982566b.11.1797535798614;
        Thu, 17 Dec 2026 11:29:58 -0800 (PST)
Received: from devuan.lan ([46.8.7.52])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805c1d950sm3276060a12.21.2026.12.17.11.29.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:29:58 -0800 (PST)
From: Herman Semenoff <germanaizek0@gmail.com>
X-Google-Original-From: Herman Semenoff <GermanAizek@yandex.ru>
To: Mathias Nyman <mathias.nyman@intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sergio Paracuellos <sergio.paracuellos@gmail.com>,
	"Chester A . Unal" <chester.a.unal@arinc9.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-usb@vger.kernel.org,
	linux-mips@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Herman Semenoff <GermanAizek@yandex.ru>
Subject: [PATCH 1/2] usb: xhci: avoid unnecessary ERDP register read when clearing EHB
Date: Thu, 17 Dec 2026 22:30:25 +0300
Message-ID: <20261217193026.24565-2-GermanAizek@yandex.ru>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217193026.24565-1-GermanAizek@yandex.ru>
References: <20261217193026.24565-1-GermanAizek@yandex.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_113001_832824_0EC4B3F3 
X-CRM114-Status: GOOD (  11.56  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In xhci_update_erst_dequeue(), xhci_read_64(&ir->ir_set->erst_dequeue)
is currently performed unconditionally at function entry. However, when
clear_ehb is true, the early-return check ((temp_64 & ERST_PTR_MASK) ==
(deq & ERST_PTR_MASK) && !clear_ehb) can never trigger and temp_64 is
immediately overwritten before writing ERDP.

Skip reading ERDP when clear_ehb is true, avoiding two redundant
uncached MMIO reads on every xHCI interrupt handler exit.

Measured on a Xiaomi Mi Router 3G v1 (MediaTek MT7621, MIPS 1004Kc)
with a 64 GB USB 3.1 flash drive (SuperSpeed BOT) on top of
imod-interval-ns=0 (with 6.6.119 xhci-hcd/xhci-mtk-hcd):
  - Raw sequential read (256 MiB, bs=1M): 107.07 -> 111.87 MB/s
  - Direct file read (64 MiB, bs=64k):    92.21 -> 98.13 MB/s
  - Direct file read (16 MiB, bs=4k):     12.51 -> 13.39 MB/s
  - Direct file write (64 MiB, bs=64k):   17.52 -> 18.54 MB/s

Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
---
 drivers/usb/host/xhci-ring.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/host/xhci-ring.c b/drivers/usb/host/xhci-ring.c
index ec278a9f9540..3313104ef5ca 100644
--- a/drivers/usb/host/xhci-ring.c
+++ b/drivers/usb/host/xhci-ring.c
@@ -3048,7 +3048,6 @@ void xhci_update_erst_dequeue(struct xhci_hcd *xhci,
 	u64 temp_64;
 	dma_addr_t deq;
 
-	temp_64 = xhci_read_64(xhci, &ir->ir_set->erst_dequeue);
 	deq = xhci_trb_virt_to_dma(ir->event_ring->deq_seg,
 				   ir->event_ring->dequeue);
 	if (deq == 0)
@@ -3057,8 +3056,11 @@ void xhci_update_erst_dequeue(struct xhci_hcd *xhci,
 	 * Per 4.9.4, Software writes to the ERDP register shall always advance
 	 * the Event Ring Dequeue Pointer value.
 	 */
-	if ((temp_64 & ERST_PTR_MASK) == (deq & ERST_PTR_MASK) && !clear_ehb)
-		return;
+	if (!clear_ehb) {
+		temp_64 = xhci_read_64(xhci, &ir->ir_set->erst_dequeue);
+		if ((temp_64 & ERST_PTR_MASK) == (deq & ERST_PTR_MASK))
+			return;
+	}
 
 	/* Update HC event ring dequeue pointer */
 	temp_64 = ir->event_ring->deq_seg->num & ERST_DESI_MASK;
-- 
2.55.0


