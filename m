Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6888C606A684
	for <linux-mediatek@archiver.kernel.org>; Mon, 28 Dec 2026 10:53:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rGegYXgc;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Fs04tsYG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=WnpKtDi/9ox4u/oqrxPrnaH8+pd4b88ZMavHHR22j44=; b=rGegYXgcsIfevyY/3QPAIWNgtO
	KOiEuJRZrgc8PDkyBkrnSHMXGQLrCFzKJ+aQu5kn2hlWtTR6SOmzD/mumDfJqvGtO2tJSy7tpQoHl
	cNyYeT+BUbqVMyUYHYeQxEiOovaSPQx53Vg4ZJkybDfyF4d5zEiqcnhNkVGRG4hhq9JfY2T7TUQAx
	ERWRT85Wuf1C865dCjhxGcqrIcfQrdnVi/enfh2+z8kzuYu4AcFEscp+GTmV9hHGRRcAOwPAZBKw0
	Zh+/qGroLvE/AIUlVIPSjjYr3Y75FLHuddsuqsuKbwz1D8/4WeS203J6Ep3A6X7BbmKgLlBn4huIP
	YHuWlMYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8MO-00000001xRG-0Vnu;
	Mon, 28 Dec 2026 10:53:48 +0000
Received: from mail-dy1-x132b.google.com ([2607:f8b0:4864:20::132b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8MK-00000001xQY-2WsL
	for linux-mediatek@lists.infradead.org;
	Mon, 28 Dec 2026 10:53:46 +0000
Received: by mail-dy1-x132b.google.com with SMTP id 5a478bee46e88-38ab58f2d41so12398815eec.0
        for <linux-mediatek@lists.infradead.org>; Mon, 28 Dec 2026 02:53:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1798455223; x=1799060023; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WnpKtDi/9ox4u/oqrxPrnaH8+pd4b88ZMavHHR22j44=;
        b=Fs04tsYG7gbKMy5O9+p9UHp1cGG6UJCH82tHaSZVfIbmyjgUP+jGRr375CqP/tYvM/
         q1eo9jZ20/+Fl4GKkAV8Bw9OeMTrpqvTt5nFOehuHDW7EKpMjvWTAQIiDKLvjBLuQy4u
         mqQYFOr9OvYUUCWjoc/dYTjS/BIFUgS2ihVAA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455223; x=1799060023;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WnpKtDi/9ox4u/oqrxPrnaH8+pd4b88ZMavHHR22j44=;
        b=bZsN0GvggAJTyf6p6qhh4+dtNGpAPih7AyrTFI8b5JkGMeRHLJjZj6CR/bn2B9vVo5
         iDq6HuV3PWBMeaY5Cl4rtxESUMMiJQE8Hs2+D/VcMeX0B5N8fQCvHC6wt+JhyXo2Gv65
         TS0WKe7yV+fJoPMr/rqdsI05vlinmN/iqmJfuOca1X5139W8hN443l858XJve6IuH0Da
         6EbqQGA2q2sa3HVrweRitYqNORqnF7pLsCR5P2AFjN5r6UCg6aiXTvUPC7kITAbA0NtB
         sygRxtrCpSWtl1iV0gUh/qAohMO648+uNClldPXf+C/PQbU8TblmfyiHxjWiCUWCmDc7
         n4+A==
X-Forwarded-Encrypted: i=1; AL+hErHNLcfy0i11qNsx+VYOgYeF30myRbV8F0p9BZyupWOyll1S7SUH8h55drT0jHlZqYYQ2IwxvsWLjI90ynIWrg==@lists.infradead.org
X-Gm-Message-State: AB4q+uF5jqlo6mbnrSiwEPdun0oHMxnrN80zfbS99w04JW30rtJbeUtG
	FiiWlP1tlj2ZMCe1HuQfD2zWmIRbTIX8kyPoypZkuVsMSOOd7YTApsb2CqKhxqQB9VuIRkHtpgE
	jjPUDzA==
X-Gm-Gg: AZFdTZfG2x4/HiKjCBZX/d2AU7nLKzItC6qr5CvrpvtgEQTSJHGireFaQkzwzjfuLHQ
	7+tLZje27DnMeftS4VK756WXOg1tfhsgxCq9ty48NP5AogUgg1kzdGQgtXxXIf3BcwaZwNIF7ps
	X/78lsRSOVx1CQcs6nYKKw9gAYaqJjj3KiZcTswfwgLki2N3MvEehuTHIulzhG+9urFelTa3aYb
	P8HKoDdhtJvwioKQWhhbWxcRAk5enLMm6mGJ7r3Ae1VoUm8r48EqsP9z2PFXXDLZWGUQ2t3AvQO
	yrxEbQ5F/mdk4SJaOhey3R3Cu/7RWyzpozgh+wlIpjZRg5hOtD3FT+BQPOnZsKH+3o2pFWWXcgu
	MGlzm/VAhA5Zum2V1riX29REDTqvui2xtrEdA+LCEBVBWlZdqFf3xu4M4Il3YzIl3TNQvYlhKKH
	BC0cACRPAUY7rYKtbN9a6hQwGsSKWo1DVmKjwaeK1GT59J7GZro1bYavLFtxsIsId/ZZAWBmMaP
	Pir4p0PZLXw+cwYQRCDyJk3+D8LYacv5JD7OvERQjiwDXvuxKtrqT8Sp6SC3RP0aSoM7Rk1yYz5
	r1ER88a9TeCFJ1qSlJGaq64fOkJQN+JQR3jAg3KMptvLc7AF4ST0nL3DU4K6M2DtySKqVJZnBf8
	j0ZPuuzA5JiAiilYKFkt+wmK9FnMr9Uk4o5y/2SQL
X-Received: by 2002:a05:7300:6401:b0:386:cffd:bda6 with SMTP id 5a478bee46e88-38b27896f98mr30031008eec.5.1798455223347;
        Mon, 28 Dec 2026 02:53:43 -0800 (PST)
Received: from fshao-cloudtop.c.googlers.com (244.140.236.35.bc.googleusercontent.com. [35.236.140.244])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm21674342eec.17.2026.12.28.02.53.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:53:42 -0800 (PST)
From: Fei Shao <fshao@chromium.org>
Subject: [PATCH 0/2] PCI: mediatek-gen3: Fix IRQ lock safety and enable
 wakeup
Date: Mon, 28 Dec 2026 18:53:17 +0800
Message-Id: <20261228-b4-mtk-pcie-gen3-skip-set-wake-v1-0-d3adc44b5934@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAJ0/MmsC/yXNyw6CMBBG4Vchs3YSKAYvr2JYlPYXx8badOolI
 by7VZff5pyFFFmgdGwWyniKyj1WdJuG3MXGGSy+mkxrhs6YPU9bvpXAyQl4RuxZgyRWFH7ZAMa
 h7a0dYL3fUY2kjLO8f4PT+Lc+pitc+VZpXT+aQsP4ggAAAA==
X-Change-ID: 20261228-b4-mtk-pcie-gen3-skip-set-wake-e903aa6eadd7
To: Ryder Lee <ryder.lee@mediatek.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_025344_780808_F33DE53D 
X-CRM114-Status: UNSURE (   4.71  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -3.4 (---)
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Cc: linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org, Jianjun Wang <jianjun.wang@mediatek.com>, linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series enables PCIe wakeup on MediaTek Gen3 controllers and fixes
an IRQ locking bug exposed by it.

Patch 1 switches mtk_pcie_irq_save() and mtk_pcie_irq_restore() to
raw_spin_lock_irqsave() to fix a potential deadlock when holding
pcie->irq_lock with local CPU interrupts enabled.

Patch 2 sets IRQCHIP_SKIP_SET_WAKE on the MSI and INTx irqchips so
enable_irq_wake() succeeds instead of returning -ENXIO.

---
Fei Shao (2):
      PCI: mediatek-gen3: Use raw_spin_lock_irqsave() in IRQ save/restore
      PCI: mediatek-gen3: Allow MSI and INTx IRQs to wake system

 drivers/pci/controller/pcie-mediatek-gen3.c | 26 +++++++++++++++++++++-----
 1 file changed, 21 insertions(+), 5 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261228-b4-mtk-pcie-gen3-skip-set-wake-e903aa6eadd7


