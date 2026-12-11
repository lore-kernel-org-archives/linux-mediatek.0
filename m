Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD3FD606A339
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 16:27:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R+6mP+pK;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=llhhAjme
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=fQutiI53fzDzWLOYYZ0NLdcf4R+mWKhC/UijnlYawjs=; b=R+6mP+pK4zNxlPFbNr2jx7XkZR
	G5Le2TB4SZrXWjXNnzKmdC7el0qpaootMf8IRNKP2j9GoYirHFHTdJpZgYKFoSyqHSXABTkxZm38J
	OxzLKWx+7JgSZ5o96qkvwZdmo3OGExAGwPvEV4FjrTswsO6ibGUlQZwvCFt0r4LaH4G6LdeM/YU9k
	ZkbyPhWazY0H00XGd/6H6axVwDr0ezcJjFGCLwBBrfhYS+yyiM89wsIaL6ZLsF/b3PgFtFEKu6f1T
	MnAKrbZRL1omKgb1Ple7k9m5MOLkbT8yTKE3OcFvWe8RWnajapk6wJsbQ4ksITLVhNSa52ls/aoub
	jVi5wZOQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3TI-00000001Jgb-1QhQ;
	Fri, 11 Dec 2026 16:27:48 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3TG-00000001Jfb-15dv;
	Fri, 11 Dec 2026 16:27:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 537AE6135B;
	Fri, 11 Dec 2026 16:27:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC2861F01563;
	Fri, 11 Dec 2026 16:27:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797006465;
	bh=fQutiI53fzDzWLOYYZ0NLdcf4R+mWKhC/UijnlYawjs=;
	h=From:To:Cc:Subject:Date;
	b=llhhAjmebl7xgcG1J4NYXFrshsmKEVBaX2Llr395/2iONIVDkm4JSSiKRPsYqO5+K
	 9oZJJDYrq/Xid4dacqmwRUl9zW594hyrF+rs5cGOUe7DhrdSJPqSFS9Dgh2jWk0wO3
	 mRM4A0uBqi0bc7bQH59E/cVvOFtqQTKfZKrT9i8WsfYwMBuwzoQWjal2rWhpZn+hkn
	 KGEb/sf3zyMZfiQgqcOCc9neu4MBg8yTQv9mravp5JQYcjxq883CUp27qYpuuoAAyI
	 gTs/zbud+CiAZn371DiJ+pF0Y/ShfNkYwR51ID63k+pi/pK2vU5JW17FVPpYyfAQk1
	 dOvDu/NZ2//tQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: =?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Ajit Khaparde <ajit.khaparde@broadcom.com>,
	Allen Hubbe <allenbh@gmail.com>,
	Alyssa Rosenzweig <alyssa@rosenzweig.io>,
	Andy Gospodarek <andrew.gospodarek@broadcom.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Dexuan Cui <decui@microsoft.com>,
	Frank Li <Frank.Li@kernel.org>,
	Gustavo Pimentel <gustavo.pimentel@synopsys.com>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Honghui Zhang <honghui.zhang@mediatek.com>,
	imx@lists.linux.dev,
	Jake Oshins <jakeo@microsoft.com>,
	Jeff Barnes <jeffbarnes@linux.microsoft.com>,
	Jingoo Han <jingoohan1@gmail.com>,
	Jon Derrick <jonathan.derrick@intel.com>,
	Jon Mason <jdmason@kudzu.us>,
	Jonathan Derrick <jonathan.derrick@linux.dev>,
	Keith Busch <kbusch@kernel.org>,
	Kishon Vijay Abraham I <kishon@kernel.org>,
	Koichiro Den <den@valinux.co.jp>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	linux-hyperv@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Marc Zyngier <maz@kernel.org>,
	Mark Kettenis <kettenis@openbsd.org>,
	Michael Kelley <mhklinux@outlook.com>,
	Minghuan Lian <minghuan.Lian@nxp.com>,
	Mingkai Hu <mingkai.hu@nxp.com>,
	Nirmal Patel <nirmal.patel@linux.intel.com>,
	ntb@lists.linux.dev,
	Peter Geis <pgwipeout@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Roy Zang <roy.zang@nxp.com>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Simon Xue <xxm@rock-chips.com>,
	Sunil Muthuswamy <sunilmut@microsoft.com>,
	Szymon Durawa <szymon.durawa@linux.intel.com>,
	Van Tassell <Eric.VanTassell@amd.com>,
	Wei Huang <wei.huang2@amd.com>,
	Wei Liu <wei.liu@kernel.org>,
	Ye Bin <yebin10@huawei.com>
Subject: [PATCH 00/12] PCI: Fix endpoint, IRQ teardown, and bounds issues
Date: Fri, 11 Dec 2026 16:26:09 +0000
Message-ID: <20261211162734.32596-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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

These issues were reported by Sashiko.

This series fixes twelve endpoint NTB/vNTB, chained-IRQ and domain
teardown, MSI-X SRCU ordering, and bounds bugs across PCI core and
controller drivers.

Cc: "Krzysztof Wilczyński" <kwilczynski@kernel.org>
Cc: Ajit Khaparde <ajit.khaparde@broadcom.com>
Cc: Allen Hubbe <allenbh@gmail.com>
Cc: Alyssa Rosenzweig <alyssa@rosenzweig.io>
Cc: Andy Gospodarek <andrew.gospodarek@broadcom.com>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Arnd Bergmann <arnd@arndb.de>
Cc: Bjorn Helgaas <bhelgaas@google.com>
Cc: Dave Jiang <dave.jiang@intel.com>
Cc: Dexuan Cui <decui@microsoft.com>
Cc: Frank Li <Frank.Li@kernel.org>
Cc: Gustavo Pimentel <gustavo.pimentel@synopsys.com>
Cc: Haiyang Zhang <haiyangz@microsoft.com>
Cc: Heiko Stuebner <heiko@sntech.de>
Cc: Honghui Zhang <honghui.zhang@mediatek.com>
Cc: imx@lists.linux.dev
Cc: Jake Oshins <jakeo@microsoft.com>
Cc: Jeff Barnes <jeffbarnes@linux.microsoft.com>
Cc: Jingoo Han <jingoohan1@gmail.com>
Cc: Jon Derrick <jonathan.derrick@intel.com>
Cc: Jon Mason <jdmason@kudzu.us>
Cc: Jonathan Derrick <jonathan.derrick@linux.dev>
Cc: Keith Busch <kbusch@kernel.org>
Cc: Kishon Vijay Abraham I <kishon@kernel.org>
Cc: Koichiro Den <den@valinux.co.jp>
Cc: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-hyperv@vger.kernel.org
Cc: linux-mediatek@lists.infradead.org
Cc: linux-pci@vger.kernel.org
Cc: linux-rockchip@lists.infradead.org
Cc: linuxppc-dev@lists.ozlabs.org
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>
Cc: Marc Zyngier <maz@kernel.org>
Cc: Mark Kettenis <kettenis@openbsd.org>
Cc: Matthias Brugger <matthias.bgg@gmail.com>
Cc: Michael Kelley <mhklinux@outlook.com>
Cc: Minghuan Lian <minghuan.Lian@nxp.com>
Cc: Mingkai Hu <mingkai.hu@nxp.com>
Cc: Nirmal Patel <nirmal.patel@linux.intel.com>
Cc: ntb@lists.linux.dev
Cc: Peter Geis <pgwipeout@gmail.com>
Cc: Rob Herring <robh@kernel.org>
Cc: Roy Zang <roy.zang@nxp.com>
Cc: Ryder Lee <ryder.lee@mediatek.com>
Cc: Sascha Hauer <s.hauer@pengutronix.de>
Cc: Simon Xue <xxm@rock-chips.com>
Cc: Sunil Muthuswamy <sunilmut@microsoft.com>
Cc: Szymon Durawa <szymon.durawa@linux.intel.com>
Cc: Van Tassell <Eric.VanTassell@amd.com>
Cc: Wei Huang <wei.huang2@amd.com>
Cc: Wei Liu <wei.liu@kernel.org>
Cc: Ye Bin <yebin10@huawei.com>

Lee Jones (12):
  PCI: endpoint: pci-epf-vntb: Cache spad_offset in epf_ntb and
    bounds-check scratchpad index
  PCI: endpoint: pci-epf-vntb: Prevent integer overflow in scratchpad
    BAR allocation
  PCI: endpoint: pci-epf-ntb: Order cmd_handler start and stop across
    both EPC interfaces
  PCI: endpoint: pci-epf-ntb: Guard epf_ntb_unbind() against partial or
    duplicate unbinds
  PCI: hv: Pass hwirq to hv_pci_vec_irq_free() and unwind parent IRQ on
    error
  PCI/TPH: Use unsigned index in write_tag_to_st_table()
  PCI: layerscape: Read populated phandle argument instead of
    uninitialised stack slot
  PCI: dwc: Synchronise in-flight MSI handlers after clearing chained
    handlers
  PCI: rockchip-dwc: Tear down INTx handler and IRQ domain on host init
    failure
  PCI: apple: Remove MSI parent IRQ domain on probe failure or removal
  PCI: mediatek: Tear down port IRQs and domains on probe failure
  PCI: vmd: Free MSI-X IRQs before cleaning up SRCU in vmd_remove()

 drivers/pci/controller/dwc/pci-layerscape.c   |  6 +--
 .../pci/controller/dwc/pcie-designware-host.c | 13 +++++-
 drivers/pci/controller/dwc/pcie-dw-rockchip.c |  4 ++
 drivers/pci/controller/pci-hyperv.c           | 23 ++++++----
 drivers/pci/controller/pcie-apple.c           | 13 +++++-
 drivers/pci/controller/pcie-mediatek.c        | 41 ++++++++++++------
 drivers/pci/controller/vmd.c                  | 20 +++++++--
 drivers/pci/endpoint/functions/pci-epf-ntb.c  | 23 +++++++++-
 drivers/pci/endpoint/functions/pci-epf-vntb.c | 43 ++++++++++++-------
 drivers/pci/tph.c                             |  5 ++-
 10 files changed, 140 insertions(+), 51 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog


