Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1E0F606A68C
	for <linux-mediatek@archiver.kernel.org>; Thu, 17 Dec 2026 19:30:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WPuuAZOm;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CzJzc6Np
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qX8RCTr+4dUjrwt9JQhTgn01HEUkqyfB3koYkSidaiU=; b=WPuuAZOmcKw5ek
	PSRJsXMBdfHauRi36WbbJNBhlCXdKa64PI/+guWyJUCbz3aObSthqxKmOreUXZQ5H3Zwn8P2BKB87
	xwE2y2uJtwmEGp5ysyXdSLhUsllJS1uwIYhFRe+72EhN0hhMg2LyZIXt8z3CrYPynK6VCYnHQWGIH
	PuokuhSvu+ZhwR3jaKNWaK+FYu0zRBUet82uJlyPWwW5Rx9ew8wRLDExh2RG8T5CnMcygqpZnHo6D
	kSOWZ62czKbonf+DqkXnqbjVmT2o1Ou2Q5YIADwRAh/ow/NWHja547a89gsThdgY8gwV5CSsKVFpZ
	NX6P0d5kjaCSB/ylkkuA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHB0-00000000FrI-2JXX;
	Thu, 17 Dec 2026 19:30:06 +0000
Received: from mail-ed1-x52c.google.com ([2a00:1450:4864:20::52c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHAv-00000000Fkq-3zKz
	for linux-mediatek@lists.infradead.org;
	Thu, 17 Dec 2026 19:30:04 +0000
Received: by mail-ed1-x52c.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso1467843a12.2
        for <linux-mediatek@lists.infradead.org>; Thu, 17 Dec 2026 11:30:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797535800; x=1798140600; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qX8RCTr+4dUjrwt9JQhTgn01HEUkqyfB3koYkSidaiU=;
        b=CzJzc6NpeCKGNL7jVIRE9xHdBCn3WrCNp7Bq7jZl887tYg1RX/Gk4R2F8BWk5P8RiQ
         r+GN5qFiBycATiPz1rw8pW7WhQXnFdrJUuny0oisPX6SRlgJQXZ8OG+G1NEfeM54msau
         vWceJUDUVXE+Dt1YS46yqtTP1k7f7CIv2AbFxZcRriiLTROUfx/F1gYrk09VJ/hWnyG6
         qxOBKhHBjEX/YffVBwUbBVfdCNtWVHJzOhClo+Ri1x+KxjQjWBx0TWfAcBLr5w2BwHGp
         bM5wtwwlbRazHOPsnRNGG76r8IATfJKKlDd5Rn1lvOH5C/P3r2znJX2QS1JR9RjC/jeb
         PVbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535800; x=1798140600;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qX8RCTr+4dUjrwt9JQhTgn01HEUkqyfB3koYkSidaiU=;
        b=CF4xMcsdwXfHlX+Qp9mGULbCZqw5AXcXueHw26CWwWP1C6Fg0uxlsVGcC4NhM959Li
         0Gc3ESTNzZXrlC/vv/hdcOOXftj6WojatpxcMyvS9SeYVCesipC+byh1YMExiNCZK9Jz
         gg8zNwCYUoAcB+r8EG4YQZJbRU7kChY280X/25oXqn2vEiq3Xy2AH8xppiCnDRBFUBDi
         SjEaIPgzhWkMzh5VJhAWe/bv44wrRH/Wrl99MgEUplAnaL4b/w+jBJcXJAF5hgsKJdDi
         D3jmdmFi7UwIuO071gVLo/0RYDCdS/sQu3VJDdJ4zx8Krm0/eiIglWoVYRYLNsCi4B4t
         hItw==
X-Forwarded-Encrypted: i=1; AL+hErEb06fUqMWRqytT2QYc7AiHJxg9TyM8Bk3yKeGT0ey2Ttir1HNMUhO/gAOnBoyH8VboQYhM7EsY51yexnrn5Q==@lists.infradead.org
X-Gm-Message-State: AB4q+uHRmceg7lqgacJCiV03hrx2fKSUSoajSLHY81Wohq/44ghadeyH
	WRkgsKHEUx5PGaOe3TXXRAtZwdPkLTAaynroa7wsYLcOflf0XGx/Wevj
X-Gm-Gg: AZFdTZfSOp767cdLfydY7qPDrH7FISlBjZ++luhro+qOjK9kJgKIvEbswgha4c8r6Xq
	WLUaBq/9yVizBMagsRBuRHR2h40GyP66nXQ7HHSeC/B7AmBaIx4e0isO3hFokgyLe2F7VR0Zun9
	KRuSFpnqFBddhlLx5lJPrVli3Y5WW/qe4/K2yg0jKcFDQ3CmMdT4h3dhp9C080ltI2cwawd6ubD
	dQwnY30iPt1ZKmp70RDQuR1sdh9R8WWj213UJpdLYXgYUgRxjcxO0esJraC7zVqGKUjbLnrTwQd
	rgBXcYNnug8Pf14GOYw/+QrVwZ6xIQ6QiC/xXM5umlBGr5/q1y1MlnJx9mTxLEO7KXogiT7BGvV
	MNeiwkxm7D9MmC1zxH+VerOCDPNnkiPPI6bKBJaTPmd8HhUL4r2NdhdPviLU6gKgOQYIijCjbrq
	bl9kFmX6MERJRFqd8H17lB6Yx3ozNNkfs7ooGYte0su3X9bD8HjQBHN6mL7AyT+BG8QZbJRayOP
	fAGz0uXpMIbNQVFCFzayfBkcQ1xWE0QOH62mcn8CJmpNkIppmaQYElHV9bCe+IhdvzuLPoLNA5p
	t8oxVZK9P1siutu+IVgztSbBAcJwQP6zAcfFJ3PA8mHcFYfF7/bomqoawWSe5XyvGt1RDc+kl4k
	9qUVtE57nKmTqW9hzmPZqW6QA+M1L6vBCoPzoQYbsp6Tp7AUPLmpOaOnDp+43lQ==
X-Received: by 2002:a05:6402:c891:20b0:6c4:dcc9:4b97 with SMTP id 4fb4d7f45d1cf-6cb35b4d31dmr1346733a12.45.1797535799669;
        Thu, 17 Dec 2026 11:29:59 -0800 (PST)
Received: from devuan.lan ([46.8.7.52])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805c1d950sm3276060a12.21.2026.12.17.11.29.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:29:59 -0800 (PST)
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
Subject: [PATCH 2/2] MIPS: dts: ralink: mt7621: set xHCI imod-interval-ns to 0
Date: Thu, 17 Dec 2026 22:30:26 +0300
Message-ID: <20261217193026.24565-3-GermanAizek@yandex.ru>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217193026.24565-1-GermanAizek@yandex.ru>
References: <20261217193026.24565-1-GermanAizek@yandex.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_113002_439553_69C59045 
X-CRM114-Status: UNSURE (   9.07  )
X-CRM114-Notice: Please train this message.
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

On MediaTek xHCI controllers, each IMOD counter tick is 8x the xHCI
specification (2000 ns instead of 250 ns), so the driver default
imod_interval of 5000 ns configures IR0_IMOD = 0x14 (20 ticks), imposing
a 40 us hardware delay per interrupt.

For synchronous USB 3.0 Mass Storage (BOT) transfers on MT7621, where
each SCSI command exchanges sequential CBW/Data/CSW phases, interrupt
moderation cannot coalesce interrupts (IRQ count stays identical) and
instead adds latency to every transfer phase.

Setting imod-interval-ns = <0> on the MT7621 xHCI node eliminates this
40 us per-IRQ delay without modifying the driver default for other
MediaTek SoCs.

Measured on a Xiaomi Mi Router 3G v1 (MT7621) with a 64 GB USB 3.1
flash drive (SuperSpeed BOT, O_DIRECT):
  - Raw sequential read (256 MiB, bs=1M): 103.16 -> 107.07 MB/s
  - Direct file read (64 MiB, bs=64k):    59.83 -> 92.21 MB/s (+54%)
  - Direct file read (16 MiB, bs=4k):     8.76 -> 12.51 MB/s (+43%)
  - Direct file write (256 MiB, bs=1M):   58.61 -> 77.00 MB/s (1st, +31%)
  - Direct file write (64 MiB, bs=64k):   9.89 -> 17.52 MB/s (+77%)

Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
---
 arch/mips/boot/dts/ralink/mt7621.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/mips/boot/dts/ralink/mt7621.dtsi b/arch/mips/boot/dts/ralink/mt7621.dtsi
index 0704eab4a80b..c6ebdeff6571 100644
--- a/arch/mips/boot/dts/ralink/mt7621.dtsi
+++ b/arch/mips/boot/dts/ralink/mt7621.dtsi
@@ -333,6 +333,8 @@ usb: usb@1e1c0000 {
 
 		interrupt-parent = <&gic>;
 		interrupts = <GIC_SHARED 22 IRQ_TYPE_LEVEL_HIGH>;
+
+		imod-interval-ns = <0>;
 	};
 
 	gic: interrupt-controller@1fbc0000 {
-- 
2.55.0


