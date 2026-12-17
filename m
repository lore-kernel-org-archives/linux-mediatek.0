Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A7A4606A323
	for <linux-mediatek@archiver.kernel.org>; Thu, 17 Dec 2026 19:30:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mTLuarK+;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WHSdbwhL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=27yS4AG2g11GoBR/xO/mKswTdc7hlLKr7YRvzY1YRzE=; b=mTLuarK+XHou/94bOZ0SgztxXN
	d0lIP5ejSD3w2njwsTAawodb2AyKnVKf1AwQurVtzepEhi7M8Ub6xjWKkr4XZ3328T5R7c/YwvC0+
	ivvjR3A65/3UYTvh5bssvnehBM+AKpQPhsPSJM69E3XMn8ofHGwAIuIMDbTzd7K6bPmPAQ4MEG9wr
	a5xJwIcN4TYjDzLtSyRhpX8NtPjYt8hGqSwayoYCojDowodK3jGMQNVt4ZZLCHpgF7/FDxgYmytmC
	YjxBUNpX1z3FeqbJ+Y7omM0GGR0ehp+kEw1y4oKkLAl/8MxBvOUGGuA8mqbQwKwi1v/Mt6RDF1qWP
	FU6lvSZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHAz-00000000Fpf-0kj0;
	Thu, 17 Dec 2026 19:30:05 +0000
Received: from mail-ed1-x52b.google.com ([2a00:1450:4864:20::52b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHAu-00000000Fkn-3zaL
	for linux-mediatek@lists.infradead.org;
	Thu, 17 Dec 2026 19:30:04 +0000
Received: by mail-ed1-x52b.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso1444334a12.1
        for <linux-mediatek@lists.infradead.org>; Thu, 17 Dec 2026 11:29:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797535798; x=1798140598; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=27yS4AG2g11GoBR/xO/mKswTdc7hlLKr7YRvzY1YRzE=;
        b=WHSdbwhLgOCekgK1bSdJ/hJZLHI3GVp9j1sjByE9Un/j9l7khNN7SY4Wc9HXziJbho
         Vy3ed6TH8sS+S8BcRnmU/RlOABScHK85/GgzaExw9+gqDil1gBt94o1kVi2cZPxvP/st
         lzkGdVSrT7pIIQwcdFj7YwYZxfAfD4f+aHP3Fb5jqUku0nflzIXGlijBmKgXogkE07bh
         BMB8W1crC5NqeIoBzyannWC0EVNRcM/3XKn1OJ0knwHnerKxTgW3Zz+JiNwjLcU2RGLQ
         seE2/3VguEnR+aXtHGTaf+AJuDuKhrA1nlh017uR7Z+lRZf4f0dhSY7fnngrhyaw4yXg
         BmRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535798; x=1798140598;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=27yS4AG2g11GoBR/xO/mKswTdc7hlLKr7YRvzY1YRzE=;
        b=TUdBInulaqeZkUNYh9+Oo7YGUVSeRN+9IC2QS6W7JSADSqEQMK+p4sV7TbQtGxxvGI
         +g8HadQTrlgj+8ee6cx77n47XGp3m/AGq70gFdg/PLLNPEgpCCB/mPfK8fqL7QUvI6sx
         AqTsA3+mGWlcKmL1fSP1Xozxp4hpYuIr/4sYwxgB2FFiYGqiQ9nj9op7UduRQqOI0R/L
         Bx7YzyChlxiRxRHmoilgiYduHnAmLaNF6GTbay/LsM7ozTc2r038iw5+Adt/Z2A9o8/K
         fif8gillwFIZPpfa+ePn6pd2c4WlI/m1R5buskMhgsky6qAJBCehqVDx12rGPeR7LC8y
         kTsA==
X-Forwarded-Encrypted: i=1; AL+hErHLqstnrhtJY4vgR1cxMGf7p63JPu7wvv4rA10S2hIw0SZKCy7RvQheXs187KSKY3T58EVzhk/0xBRxuywhTQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uEqfilhz0mM5QB7bhonvwaH9+X/to+JM2/vTR2wLHzBu07MA7E8
	6OblSOCV8k5E9iBone/zu78H4UBoHPgaWV5sCNt3SNFhkxZa2JaIi0ii
X-Gm-Gg: AZFdTZee5sL9jTJ/e+O+keZqgfCIaPp75XB16upfLOPI3BYZx9kobg7bqa9fsjUQwL9
	bfIJOtdW5SI3gK/asqhTiIIvvg0fKwqK/Uvme6FzfnuwyMa0WyhhIzmJwz8srko/JLPoaL1Ev2X
	tz3H2bm2Wf30lH3UhZ8KSWz/DSPy5+HCB7/6kBIDrP18EKnHnURI2aXArj3wzQbmkWORvIMlk6p
	GcffugF6PUDXeYPrpF6TDdMBwJieejA3H16DKMUWVrntsnjn3JF51sysFzuN71kGQGuefef9K9Z
	tWn59CJYFjg2DFsYD11mF3vrS8qlekNsOOwSIe7q36qbq7Lcncc+L15VsLnxLEBFt9FIa3w29vt
	M1BM5rE/zDV5oPEPyIr5rRydkcXR+Pm3v94bhjRUSavspSH5M3FcZlNzMyk0gATyIF4BQCaXoDU
	sncMw5qij2WdGhBH4WwZReliT4gL36CwpDCKb0ipArXHfyHAPpTgEjAeqXupW1xiqkqYt9VftPz
	/umZXFTOQICDWBRP/VFPdgn+3OqFS/DK9jlRSFiDuXBZNdyepsemcmWeTcm/2a1deGvd8dT8+QU
	efgyCFux1+164qHmcBch2zcLV44jBEoEmEMRTAUob4xcc0Vlh2xeNH5QzuYhjLbxbH7X+06IkTJ
	ShB/cTiAw4kNGgRadjHdWjp7UL0nLD5zu2qDBgrjss7dD5tfIj2FfBj0XXUO+mF40QMCS0xssG2
	Bptih0/Ys=
X-Received: by 2002:a05:6402:1e93:b0:6bd:304c:688f with SMTP id 4fb4d7f45d1cf-6cb3548300amr1819828a12.8.1797535797584;
        Thu, 17 Dec 2026 11:29:57 -0800 (PST)
Received: from devuan.lan ([46.8.7.52])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805c1d950sm3276060a12.21.2026.12.17.11.29.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:29:57 -0800 (PST)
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
Subject: [PATCH 0/2] usb: xhci / MT7621: optimize USB 3.0 throughput and latency
Date: Thu, 17 Dec 2026 22:30:24 +0300
Message-ID: <20261217193026.24565-1-GermanAizek@yandex.ru>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_113001_871584_A22517FC 
X-CRM114-Status: UNSURE (   6.62  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series optimizes USB 3.0 (xHCI) throughput and latency on MediaTek
MT7621 SoCs without changing compilation flags, disabling features, or
altering block device max_sectors:

1. Avoid two redundant uncached MMIO reads of the ERDP register in
   xhci_update_erst_dequeue() whenever clear_ehb is true (every xHCI
   interrupt handler exit).
2. Set imod-interval-ns = <0> on the MT7621 xHCI DT node, eliminating
   the 40 us hardware interrupt moderation delay per IRQ (due to MTK's
   8x IMOD tick) that stalls synchronous USB 3.0 Mass Storage (BOT)
   command/data/status phases.

Tested on a Xiaomi Mi Router 3G v1 (MT7621) with a 64 GB USB 3.1 flash
drive (SuperSpeed BOT, O_DIRECT):
  - Raw sequential read (256 MiB, bs=1M): 103.16 -> 114.41 MB/s (+10.9%)
  - Direct file read (256 MiB, bs=1M):    111.30 -> 116.93 MB/s (+5.1%)
  - Direct file read (64 MiB, bs=64k):     59.83 ->  98.13 MB/s (+64.0%)
  - Direct file read (16 MiB, bs=4k):       8.76 ->  13.39 MB/s (+52.9%)
  - Direct file write (256 MiB, bs=1M):    58.61 ->  77.16 MB/s (+31.6%, 1st run)
  - Direct file write (64 MiB, bs=64k):    12.20 ->  19.65 MB/s (+61.1%, 1st run)

Herman Semenoff (2):
  usb: xhci: avoid unnecessary ERDP register read when clearing EHB
  MIPS: dts: ralink: mt7621: set xHCI imod-interval-ns to 0

 arch/mips/boot/dts/ralink/mt7621.dtsi | 2 ++
 drivers/usb/host/xhci-ring.c          | 8 +++++---
 2 files changed, 7 insertions(+), 3 deletions(-)

-- 
2.55.0


