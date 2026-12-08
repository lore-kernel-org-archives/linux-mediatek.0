Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AA53606A6B3
	for <linux-mediatek@archiver.kernel.org>; Tue,  8 Dec 2026 17:40:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Hc1Sj9Vv;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LX/Ju1Z7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=99CMwpHO0BVQYz25xLWvXp3oCNhdg15D7K2JOfLwzvc=; b=Hc1Sj9Vv/viPi3Bk0hSCFauRnn
	+bcYCwVcY6vxoNkB5+qyz8Ddc7Hp/9KYgWlp8kybEZYXDhBTMyOiwN4duDzhxJ+4EabecJuzw5Afa
	rZBQrEE4yXa7SB9nt5yYgVHRInzLINOVAqjPtbH4rvQlgh0fOphjwmfJe78EgjUFx3MVZ8XlwMmgV
	B6766gvp7XcGmB7y4fe+0l6m96mhoGqiBiHjg0BqKv2n48awCgyWjbCHVZa/+9nFMa6dwlzuo6871
	Uqu3kGlf10e5ponFvsDEVTcOCsCqgtRgdNASH7Dq2k+DXVmQ9hRg3SR96cHB6HYnQvfBgDPpmiJbo
	LvKLeUow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazBS-00000009qwm-3lwm;
	Tue, 08 Dec 2026 17:40:58 +0000
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazBN-00000009qv5-39Jg
	for linux-mediatek@lists.infradead.org;
	Tue, 08 Dec 2026 17:40:57 +0000
Received: by mail-pl1-x634.google.com with SMTP id d9443c01a7336-2f041f88577so783175ad.1
        for <linux-mediatek@lists.infradead.org>; Tue, 08 Dec 2026 09:40:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796751650; x=1797356450; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=99CMwpHO0BVQYz25xLWvXp3oCNhdg15D7K2JOfLwzvc=;
        b=LX/Ju1Z7oBigfT3aLkhYIpuSpx1GKirYa92lhh/imwWW5GK0QbmOcCFB8bIz83wHDD
         2X5N5T8AKKT8d9Y1Wdl/DjG/TimI16a5QglqagvIXqFGdS0aV4WcfiKE3ZOg0yoR/G5N
         bvsB6YNRmrsjKiJlCP2zXK2mbqWdvAZpxfkGyFKLqsiSEgo162bwpFab8/4I5aXHMfqV
         HFGeohFtWxTJfgt+WEywk/5Ow/AOSVGH/jM2x5wThtrBGVT80xZEqUcR7e5NXTWrcM0b
         HG/jYo2D0pV0rD2kQL71hRMhp1AUAgGOniHC+HGEeIgcHWso5kwG/bucANmiMSKj0xA+
         d4oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751650; x=1797356450;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=99CMwpHO0BVQYz25xLWvXp3oCNhdg15D7K2JOfLwzvc=;
        b=K9O7kSI1AjjKPllG0ncqObQU8at18+Un7eAWYU4FhwXljZ/goBZAtkP1h6DupiKI4S
         k5icGFPO64Kz74BFj0hXgpQHZSMtNy2fLhqc0HKpApuQUDYe/O0DjAJ/+KLrBWnfqu04
         ryTn8ftqiZhikJKACCUBUM2BJqJBjE1uNqiZHx62F401FgXmzGSRVs2F13fQE0xISfjq
         6HADdNk5FVnS57/EQuYlvliwXjmyl/RsiKEExacKeIVFR4mcIKzW91EZYZTtgSqjpVOK
         yZSrfyM/6N+zB/7Bpx29QzV0r782cddxfTWtg+aA11t8zOAicAQYBPP54s/l/LvdVMxl
         w6Hg==
X-Forwarded-Encrypted: i=1; AL+hErGWAAQjrrIBPIUJhvMpb6N1ECzgw7Vf7gzJzUPtIpYKhaN3InreIS0KdhqcqwnHf7j4vOxdfzb82pPdiumsGw==@lists.infradead.org
X-Gm-Message-State: AB4q+uHQehHzH7cwJQk6BWA0Y5+Py9aICTS2BGUlzIPP41WLBseRE9N7
	IF3QR1ZGQZetpE44n7ESUejcY4fK5aNIzmbfB3eA2LZ+g2wQVP/SctU=
X-Gm-Gg: AZFdTZdtowVuhZBbx5gd9QSGW9moEFVqFEo0/7EIFfti0R+IkyVgBDilgqhNlKCJuQG
	IE0oC7W5RTmVaOoJNmMRXRqTzhCHqmk8kPxQCxAt7I1k0uQzTo/Q+TcEisPh3B25Z6AT/DG4sFo
	i4j+RK+e6+r1KbnKnhn7h2ltDp/YLrGIaB0iXOYcjsq0BBzlEInGyZO08c6Itx/gtqHG5Pj29KN
	Iq+zj6nvKdXdMJ3iByRo0G81f3qYp5tklTKiVkxtg5BjjGyigRoj0Bz5ilnR1N1COKDNlgD1fsI
	K5UjfYhXZYjhZ8w/241z4JBrJTEtp2Wnf2Pc846BHIwSIJelj95eX1zmZnLwneWVAg1iqiIRVxf
	fy7zTLWoDurgo/spY082AfPaU6Jf/crjLyuONm8z2irnuputdXrEjCepVQFbK5WBTzkeUqFAEAX
	c2Y8b+9itD0+5rq6mVHSi2qUXrl8MkL7X0leBuenYYYI43+nSXcDrQdZNvVaGZa7+CclGczEYe+
	fY+S7AnHxdIS4vGyH0QUsE0bquOxtNZ3Vqz6RDrgUMZwon0T9XVYpJqF9/10pyZyP4f1Iirhug7
	PPvjkZoEZz9g0iHp1gWVJRlaSpqk3xj2k9xTzr5bQTfD1hc7uTDJ3qzpvJW6GADjFKdx
X-Received: by 2002:a17:903:2391:b0:2db:3b35:1ac6 with SMTP id d9443c01a7336-2f1b9ec745amr152372835ad.5.1796751649755;
        Tue, 08 Dec 2026 09:40:49 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:b5bd:c7a6:ab1c:a204])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b79904d6sm70903155ad.76.2026.12.08.09.40.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 09:40:49 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Sean Wang <sean.wang@mediatek.com>,
	Vinod Koul <vkoul@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Frank Li <Frank.Li@kernel.org>,
	dmaengine@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] dmaengine: Fix channel unregistration in three DMA drivers
Date: Wed,  9 Dec 2026 01:40:44 +0800
Message-ID: <20261209.dma.179674684729.76181.9303558247913646915.0@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_094056_363737_5D52FAEC 
X-CRM114-Status: UNSURE (   5.98  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The DMA core unregisters channel devices by walking the channel list.
These three drivers remove the list entries too early during teardown.
This series keeps the entries available until the core has finished.

The first patch reorders teardown for MediaTek UART APDMA. The second
moves TI EDMA slave-channel cleanup after DMA device unregistration.
The third preserves the MediaTek HSDMA channel list and withdraws the
OF DMA controller before unregistering the DMA device.

The affected driver objects were compile-tested on arm64 with GCC 14.2
and W=1 against next-20261130. Not runtime-tested.

Static refcount analysis identified the problems. An LLM assisted with
code review and patch drafting.

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8

