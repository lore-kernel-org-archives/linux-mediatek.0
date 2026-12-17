Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FAC6606A323
	for <linux-mediatek@archiver.kernel.org>; Thu, 17 Dec 2026 13:58:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KEHyrfbA;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dxMgYG2s
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=iqehyZmBtmEzmeN0413dRVBgpFPPCmLUMNWneDq6Z+0=; b=KEHyrfbAt8tEXG
	PgkcU7x02QVW24WaOdpNU6hy+/DpPC5wCUmEFXwk8jXWYKDx+hOB4W3NYxjs5FjkPDpCHPc/DhbjC
	MJwbjQUGJd58uwAxGy/ZJ0r1VcJwz0kG920DPtOx62ojT0WbMLKuQmaHarKPZHMeMKRRvkU/JlQoS
	9zOqpNWkyw4ADty2swXj0jH65xr5w+npi68B5LPmIOX23mkAiIQsEPkpRZH6lCHRKaYLRHFkgP35y
	qrCU5EO0Nz4l4+LvWYCZNJWfYS8LLJNpprZEBJDmhkjHpaugl2ZkQYdTgR5rED97kxDpNVdXuE3VU
	Eh6WzetTYikxEhBZ68jg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeC05-0000000GxOq-0uUA;
	Thu, 17 Dec 2026 13:58:29 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeC02-0000000GxMa-2azE;
	Thu, 17 Dec 2026 13:58:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E88F86252C;
	Thu, 17 Dec 2026 13:58:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68E3B1F00936;
	Thu, 17 Dec 2026 13:58:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797515905;
	bh=iqehyZmBtmEzmeN0413dRVBgpFPPCmLUMNWneDq6Z+0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=dxMgYG2s1pJCEf5W/CuLN6Wzcd5afbwyiyyrKb0uJl0D8pemQuuoViaetLiLpzldI
	 /uPq1QKWYN7K31fuXx4hZwn6AvE0sk3wv+z8sHwZ07PokEShwjRhrq3W4FCwNEtnnB
	 yEpUyoRYPPMhh4OHW1aXdpzmaHUROl1hOcxRn5tsvepyR4C6WxvV0Ba7UI1LyH5HXI
	 c+c7R6UZLAHBkYuNgi+CgUmi5TZLbn8Gsak5iW7VNVwh8II60+7AXDN9fnyADmxRbB
	 Pk/M4DNwwkfr1ZFh81bB0GQUCzVNolsZ5FxBi75oB2DPTQl98t+HDkAlXG8TwOvE62
	 ZvbLufgHh8cxw==
From: Manivannan Sadhasivam <mani@kernel.org>
To: Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Heiko Stuebner <heiko@sntech.de>, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, Lee Jones <lee@kernel.org>
Cc: =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Ajit Khaparde <ajit.khaparde@broadcom.com>, Allen Hubbe <allenbh@gmail.com>, 
 Alyssa Rosenzweig <alyssa@rosenzweig.io>, 
 Andy Gospodarek <andrew.gospodarek@broadcom.com>, 
 Arnd Bergmann <arnd@arndb.de>, Bjorn Helgaas <bhelgaas@google.com>, 
 Dave Jiang <dave.jiang@intel.com>, Dexuan Cui <decui@microsoft.com>, 
 Frank Li <Frank.Li@kernel.org>, 
 Gustavo Pimentel <gustavo.pimentel@synopsys.com>, 
 Haiyang Zhang <haiyangz@microsoft.com>, 
 Honghui Zhang <honghui.zhang@mediatek.com>, imx@lists.linux.dev, 
 Jake Oshins <jakeo@microsoft.com>, 
 Jeff Barnes <jeffbarnes@linux.microsoft.com>, 
 Jingoo Han <jingoohan1@gmail.com>, Jon Derrick <jonathan.derrick@intel.com>, 
 Jon Mason <jdmason@kudzu.us>, Jonathan Derrick <jonathan.derrick@linux.dev>, 
 Keith Busch <kbusch@kernel.org>, Kishon Vijay Abraham I <kishon@kernel.org>, 
 Koichiro Den <den@valinux.co.jp>, Krzysztof Kozlowski <krzk@kernel.org>, 
 linux-hyperv@vger.kernel.org, linux-pci@vger.kernel.org, 
 linuxppc-dev@lists.ozlabs.org, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 Marc Zyngier <maz@kernel.org>, Mark Kettenis <kettenis@openbsd.org>, 
 Michael Kelley <mhklinux@outlook.com>, 
 Minghuan Lian <minghuan.Lian@nxp.com>, Mingkai Hu <mingkai.hu@nxp.com>, 
 Nirmal Patel <nirmal.patel@linux.intel.com>, ntb@lists.linux.dev, 
 Peter Geis <pgwipeout@gmail.com>, Rob Herring <robh@kernel.org>, 
 Roy Zang <roy.zang@nxp.com>, Ryder Lee <ryder.lee@mediatek.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, Simon Xue <xxm@rock-chips.com>, 
 Sunil Muthuswamy <sunilmut@microsoft.com>, 
 Szymon Durawa <szymon.durawa@linux.intel.com>, 
 Van Tassell <Eric.VanTassell@amd.com>, Wei Huang <wei.huang2@amd.com>, 
 Wei Liu <wei.liu@kernel.org>, Ye Bin <yebin10@huawei.com>
In-Reply-To: <20261211162734.32596-1-lee@kernel.org>
References: <20261211162734.32596-1-lee@kernel.org>
Subject: Re: (subset) [PATCH 00/12] PCI: Fix endpoint, IRQ teardown, and
 bounds issues
Message-Id: <179751588800.107834.4784085495114646201.b4-ty@b4>
Date: Thu, 17 Dec 2026 19:28:08 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.16.0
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Fri, 11 Dec 2026 16:26:09 +0000, Lee Jones wrote:
> These issues were reported by Sashiko.
> 
> This series fixes twelve endpoint NTB/vNTB, chained-IRQ and domain
> teardown, MSI-X SRCU ordering, and bounds bugs across PCI core and
> controller drivers.
> 
> Cc: "Krzysztof Wilczyński" <kwilczynski@kernel.org>
> Cc: Ajit Khaparde <ajit.khaparde@broadcom.com>
> Cc: Allen Hubbe <allenbh@gmail.com>
> Cc: Alyssa Rosenzweig <alyssa@rosenzweig.io>
> Cc: Andy Gospodarek <andrew.gospodarek@broadcom.com>
> Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
> Cc: Arnd Bergmann <arnd@arndb.de>
> Cc: Bjorn Helgaas <bhelgaas@google.com>
> Cc: Dave Jiang <dave.jiang@intel.com>
> Cc: Dexuan Cui <decui@microsoft.com>
> Cc: Frank Li <Frank.Li@kernel.org>
> Cc: Gustavo Pimentel <gustavo.pimentel@synopsys.com>
> Cc: Haiyang Zhang <haiyangz@microsoft.com>
> Cc: Heiko Stuebner <heiko@sntech.de>
> Cc: Honghui Zhang <honghui.zhang@mediatek.com>
> Cc: imx@lists.linux.dev
> Cc: Jake Oshins <jakeo@microsoft.com>
> Cc: Jeff Barnes <jeffbarnes@linux.microsoft.com>
> Cc: Jingoo Han <jingoohan1@gmail.com>
> Cc: Jon Derrick <jonathan.derrick@intel.com>
> Cc: Jon Mason <jdmason@kudzu.us>
> Cc: Jonathan Derrick <jonathan.derrick@linux.dev>
> Cc: Keith Busch <kbusch@kernel.org>
> Cc: Kishon Vijay Abraham I <kishon@kernel.org>
> Cc: Koichiro Den <den@valinux.co.jp>
> Cc: Krzysztof Kozlowski <krzk@kernel.org>
> Cc: linux-arm-kernel@lists.infradead.org
> Cc: linux-hyperv@vger.kernel.org
> Cc: linux-mediatek@lists.infradead.org
> Cc: linux-pci@vger.kernel.org
> Cc: linux-rockchip@lists.infradead.org
> Cc: linuxppc-dev@lists.ozlabs.org
> Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>
> Cc: Manivannan Sadhasivam <mani@kernel.org>
> Cc: Marc Zyngier <maz@kernel.org>
> Cc: Mark Kettenis <kettenis@openbsd.org>
> Cc: Matthias Brugger <matthias.bgg@gmail.com>
> Cc: Michael Kelley <mhklinux@outlook.com>
> Cc: Minghuan Lian <minghuan.Lian@nxp.com>
> Cc: Mingkai Hu <mingkai.hu@nxp.com>
> Cc: Nirmal Patel <nirmal.patel@linux.intel.com>
> Cc: ntb@lists.linux.dev
> Cc: Peter Geis <pgwipeout@gmail.com>
> Cc: Rob Herring <robh@kernel.org>
> Cc: Roy Zang <roy.zang@nxp.com>
> Cc: Ryder Lee <ryder.lee@mediatek.com>
> Cc: Sascha Hauer <s.hauer@pengutronix.de>
> Cc: Simon Xue <xxm@rock-chips.com>
> Cc: Sunil Muthuswamy <sunilmut@microsoft.com>
> Cc: Szymon Durawa <szymon.durawa@linux.intel.com>
> Cc: Van Tassell <Eric.VanTassell@amd.com>
> Cc: Wei Huang <wei.huang2@amd.com>
> Cc: Wei Liu <wei.liu@kernel.org>
> Cc: Ye Bin <yebin10@huawei.com>
> 
> [...]

Applied, thanks!

[02/12] PCI: endpoint: pci-epf-vntb: Prevent integer overflow in scratchpad BAR allocation
        commit: 5389d5aca3a40d278e101b84ea9f59f86ddfc629
[04/12] PCI: endpoint: pci-epf-ntb: Guard epf_ntb_unbind() against partial or duplicate unbinds
        commit: 1f46854a35a93f0722c7f8937a4e92f0030b8539
[05/12] PCI: hv: Pass hwirq to hv_pci_vec_irq_free() and unwind parent IRQ on error
        commit: e6d1f3449423ecf9d2e86f909754ff8bd35b1334
[08/12] PCI: dwc: Synchronise in-flight MSI handlers after clearing chained handlers
        commit: ea1523b95aef84076fcd674a6254cfa2626ba1fe
[10/12] PCI: apple: Remove MSI parent IRQ domain on probe failure or removal
        commit: 0ca5dc515c77d71b17c8e02cca8c4744e96ec444
[11/12] PCI: mediatek: Tear down port IRQs and domains on probe failure
        commit: 051f418924f472ff800425829889f63ad4fec694
[12/12] PCI: vmd: Free MSI-X IRQs before cleaning up SRCU in vmd_remove()
        commit: 73337f2518143ade25f94c63b4329fe2f1f31d45

Best regards,
-- 
மணிவண்ணன் சதாசிவம்



