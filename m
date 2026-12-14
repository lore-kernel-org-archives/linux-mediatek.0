Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A632606A334
	for <linux-mediatek@archiver.kernel.org>; Mon, 14 Dec 2026 11:59:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gApfpmOZ;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=oKhJWqJX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=kwZxBVgFeCKmPriMQDJvercigdr//X6gjSyi0UlVJnU=; b=gApfpmOZLOzQSJ87In+cZKccYU
	9tvg/MYLg1i2QZvG48cFPkO6vipj2ay5dKv310xpcNdZ0euG0WqP/tdOevDYLpTtOC9RU3+UZ0lVT
	uMlr2DG00OeSCBfIK/5bRcs7NcY6Lk2uv79xnfCSU5QFOtfACf3pNodTDwZ9O1r4HQZjHAuZOK7kI
	7VfWvJ/3s8Pt6zj1ndao4qFLn2F3oRba1n+CrCYoYSX3MZVN+REw7vl5TvLwMuaeWmg2It88wwB1A
	OJ5JS9Q7+DHeQ8tQcui4Du4nymU39Oae932LZDBvODM+iEmjZ5kObkhi2O+hrmo5m7+urzdLG8jIS
	BKXDRdrA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4i0-00000007RFQ-3Cji;
	Mon, 14 Dec 2026 11:59:12 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4hx-00000007RDt-2Ivf;
	Mon, 14 Dec 2026 11:59:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797249547;
	bh=mFA+F7G7zaSrzurFR52P5paM2RVtqlVgqtVgmGTfzJM=;
	h=From:To:Cc:Subject:Date:From;
	b=oKhJWqJXQn510SXJhLom61S9YlofwJzDHZRs1ABiCHXspDSuEbkgTyRiWbaVQfGw9
	 lWqMkwZSggvauoj9D+bXmcdQBTZbdMfVuCyqeQhkLQDaQn2jefaULRZRVuydaL75fp
	 CsPQGBxYROf0dolWC96+HtvPncn6/Db+vhoNAtcG93Nxd9Vp87nQiRFZ6dpkipkdPF
	 uS8K6+bC2CWt7867trg97TkqaGENGOHByPRZqB5uW+c5TxLdYRzmOIh00bWcMUrVQk
	 g9C7Ze5dl/CirsuZRSV4v0G1Ff1Bx/rSq40+PWjrndyOxTvcrAwMm3tz/T6sVnuxYE
	 ab/3C5HWI+VLA==
Received: from IcarusMOD.eternityproject.eu (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id A954C17E034E;
	Mon, 14 Dec 2026 12:59:06 +0100 (CET)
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
Subject: [PATCH v2 0/2] Introduce MediaTek VDisp Interrupt Crossbar driver
Date: Mon, 14 Dec 2026 12:59:00 +0100
Message-ID: <20261214115902.1974147-1-angelogioacchino.delregno@collabora.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_035909_752236_FF8D910A 
X-CRM114-Status: GOOD (  13.80  )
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Changes in v2:
 - Fixed structure members code style (tabs)
 - Clarified description of return value of irq_mtk_vdisp_find_free_slot()
 - Remvoed spinlocks from domain_alloc, domain_free
 - Added check for nr_irqs != 1 in domain_alloc, domain_free
 - Rewritten irq_mtk_vdisp_resume function
 - Migrated to devm_irq_domain_instantiate()
   - Now uses irq_domain_info's .init(), .exit() functions to register
     and unregister syscore ops
   - Moved interrupt selection registers zeroing and crossbar start
     at domain init time
   - Added disablement of crossbar at domain exit time
 - Migrated to be a module_platform_driver
 - Removed static irq_mtk_disp pointer as not needed anymore (and should
   never been there in the first place anyway)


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
 drivers/irqchip/irq-mtk-vdisp.c               | 398 ++++++++++++++++++
 4 files changed, 469 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/interrupt-controller/mediatek,mt8196-vdisp-irq.yaml
 create mode 100644 drivers/irqchip/irq-mtk-vdisp.c

-- 
2.56.1


