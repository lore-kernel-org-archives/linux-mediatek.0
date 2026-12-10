Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABB68606A33F
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 11:58:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NrmwVgFd;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=kMvlXzfZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=e5dMWSs1qs3Vry0J63XjSdNQU7L13qiWShIOS7CL5MA=; b=NrmwVgFdHrWhYRjO4H8foyNviR
	PH2G7p1L375FK91Uy2iG8TNunXDZKyva32DGhSIDQAFyIneBS3zAY7LlWKIzTex0eKbKWwMKlQoKC
	+J1ApIRiXv4VrneJY9UNCEmcTEkahQh5AxtK8Q8PAKJAHikwwi45bNyI5JN7SdPDVwx1FVYaCbKAY
	WKnSVsxzDjBNjm6YOjz1y6kJLbBe5HRCloxnGLZVPMHwkPhp5QF5t12aslZaOJbQxM+WvrDm8+tB3
	TgVQfnu6z1Jhp0l0CGQkfa1nqnAyujCxJVP9iZ5g59PBHHVj4QRvH6lquhE9WP7Lb+V2dbcMg5ZRb
	YsI4iu0w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcn2-0000000EtL4-16ew;
	Thu, 10 Dec 2026 11:58:24 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcmy-0000000EtIj-35v0;
	Thu, 10 Dec 2026 11:58:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796903898;
	bh=OJX5Irfzp2/Flu4adPy1JK97TDSocdEyaYGAN6Jm6wg=;
	h=From:To:Cc:Subject:Date:From;
	b=kMvlXzfZa5/hPuOJwIqOaZYj6sOI+Tc40193WzcgvdN0dRiXFrNsVFOGg3Xl9EnTu
	 YT/CZsBphprNum74/LglJ7hOezVQqogeOvf5853MEGbAoEskJ42Z2KFo1KHFBQn/LM
	 j7m1X4waG2sXGNiGrkCY0A436xlux3Dq4R8LZJOhklpR2HMWp18ZE4cUCoVYCWffj1
	 glbAZznFCmf/edqNR5LydVEk2IxRx41or6TmdndUj9sit4+EHHvWFwp2/xaKIUXvvP
	 iWQXWXWu8Hku5S3HAZsq1KcAQvNW+bKK/qhRgKWXBZO0vzRYhyWeJDPS1rbcTe0rPG
	 Al/AsHfejpN4w==
Received: from IcarusMOD.eternityproject.eu (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id A005E17E02F2;
	Thu, 10 Dec 2026 12:58:17 +0100 (CET)
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
To: tglx@kernel.org
Cc: radu@rendec.net,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	kees@kernel.org,
	gustavoars@kernel.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-hardening@vger.kernel.org,
	kernel@collabora.com
Subject: [PATCH 0/2] Introduce MediaTek VDisp Interrupt Crossbar driver
Date: Thu, 10 Dec 2026 12:57:48 +0100
Message-ID: <20261210115750.120555-1-angelogioacchino.delregno@collabora.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_035820_936643_CB05F4A5 
X-CRM114-Status: GOOD (  11.12  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This adds support for the Interrupt Crossbar IP found in the multimedia
portion of newer MediaTek SoCs, like the MT8196 Kompanio Ultra 910,
MT6991 Dimensity 9400, MT8894 Genio Pro 5100 (as having exactly the
same crossbar IP), and MT6993 Dimensity 9500 (which should have the
same IP, but can't verify as I don't have this hardware, so this is
effectively left out of the advertised support, but still saying it
here for anyone potentially interested in that).

This crossbar is mainly used for routing interrupts from the Display
Controller, but also supports some IRQs for the Media Data Path 3 IP
and potentially others (especially on future SoCs).

The vdisp interrupt crossbar driver (and binding, as in, was used in
a real and practically final devicetree) was tested on the MT8196/8894
SoC, on an Acer Chromebook Plus Spin 514, and also on a MediaTek Genio
Pro 5100 board.

AngeloGioacchino Del Regno (2):
  dt-bindings: interrupt-controller: Add MediaTek VDisp IRQ Crossbar
  irqchip: Add support for the MediaTek VDisp Interrupt Crossbar

 .../mediatek,mt8196-vdisp-irq.yaml            |  55 +++
 drivers/irqchip/Kconfig                       |  15 +
 drivers/irqchip/Makefile                      |   1 +
 drivers/irqchip/irq-mtk-vdisp.c               | 402 ++++++++++++++++++
 4 files changed, 473 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/interrupt-controller/mediatek,mt8196-vdisp-irq.yaml
 create mode 100644 drivers/irqchip/irq-mtk-vdisp.c

-- 
2.56.1


