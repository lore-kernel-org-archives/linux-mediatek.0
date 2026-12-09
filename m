Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 950E1606A31D
	for <linux-mediatek@archiver.kernel.org>; Wed,  9 Dec 2026 06:26:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DmP4invZ;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ed3/KiiZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=afRe1OPklEk5FqeFbwhtFTTNd4zDPHAerKsn5EXFtm8=; b=DmP4invZkLfxUMpJ5CK0FXVCnU
	V0NjhcGFM2mP2xqM7D4EUwIYXj/BhaBqncaMQtnKi2TE5T0Pk0opYhNfmMPNh2GN8z2d0XDXMF6GR
	OhO02+IhhQ1IdIjLPt1vLh9Qkq9OpFs8yje+ztDM6jwBKPoEBHjWje/nNWPQYKDKnjN2J7zII29sN
	yeELoxUnpghAnmuJGa8SI+E5GBvfow8+MNWeyKj3rROh+WH6JInvvkSquErIN61yA6xUYGW6y2jF/
	2lY4JXwqjuTcPR1eDp55NVAdIIHqo2Kn4pXk0ISuF8eFG16zwY+MyoRjle+9rkShRg2JyDkk3VtFH
	8I6lVQwA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbB7p-0000000Axdi-17L1;
	Wed, 09 Dec 2026 06:26:01 +0000
Received: from mgamail.intel.com ([192.198.163.10])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbB7e-0000000AxdD-26Nv;
	Wed, 09 Dec 2026 06:25:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796797551; x=1828333551;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=afRe1OPklEk5FqeFbwhtFTTNd4zDPHAerKsn5EXFtm8=;
  b=Ed3/KiiZQkz2afZ9zWvXwbgO31QRQ2NoTTecCmgbe+j9OgpgvN9lX9f3
   +lHNhbsEhifEV9wU8DPmgHpsIVXZPw7xaBPbKdlBan9eRLIR9mPxz8Yr5
   SPN5n0pn2AIMYpbgKhUTjBSzdEl6fSKC3H8T9yh7DLQCmyzkDLwuQ8Hud
   7KBv5s41Rmdnz6tNTPoxgHhtAPdEnFCimo4f75aw0GoW5CJgJTNXSdvlF
   l8QAjRgoX+0DBCMEE1I+0xeBYldQNXJjvnrsAJvCdccng5yMz8iX6BzqS
   0r4fILkxUxRypBRv1ksQBcB79GviJ9ymal8nLfJ23LaXn64jFq1RTj5Nd
   g==;
X-CSE-ConnectionGUID: p1MVADQMSimLpHeiSGbb8A==
X-CSE-MsgGUID: Z4gikvn8QYKqQ6weO1cQwA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5646311"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5646311"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 22:25:50 -0800
X-CSE-ConnectionGUID: R5gEjwapRAWy/aZVQ93b3g==
X-CSE-MsgGUID: AhwUAK3OTqyCH96c3QlEcw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15097490"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa004.fm.intel.com with ESMTP; 08 Dec 2026 22:25:47 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id A982A99; Wed, 09 Dec 2026 07:25:45 +0100 (CET)
Date: Wed, 9 Dec 2026 07:25:45 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: Chunfeng Yun <chunfeng.yun@mediatek.com>
Cc: Mika Westerberg <westeri@kernel.org>,
	Andreas Noever <andreas.noever@gmail.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Sven Peter <sven@kernel.org>,
	Yehezkel Bernat <YehezkelShB@gmail.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH v4 00/14] thunderbolt: Add platform NHI driver and
 modularize PCIe NHI
Message-ID: <20261209062545.GF210128@black.igk.intel.com>
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_222554_103743_E2BFAEAC 
X-CRM114-Status: GOOD (  31.11  )
X-Spam-Score: -5.0 (-----)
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Sat, Dec 05, 2026 at 04:33:25PM +0800, Chunfeng Yun wrote:
> Historically, the USB4 / Thunderbolt subsystem has had a hard dependency
> on PCI, bundling the core framework, the PCIe-attached Native Host
> Interface (NHI) driver (pci.c), and the Intel Connection Manager (icm.c)
> into a single module (thunderbolt.ko).
> 
> Modern ARM64 SoCs (such as MediaTek MT8901 / MT8992) integrate the USB4
> host router and NHI directly as a memory-mapped platform device described
> via ACPI ("ACPI0015"). Furthermore, embedded and SoC-based platforms
> often lack PCIe-attached host routers and do not require Intel ICM
> support, making a mandatory PCI dependency and bundled PCIe code
> undesirable.
> 
> This series:
> 1. Fixes an initialization race and error unwind issue in nhi_probe().
> 2. Refactors and encapsulates internal subsystem interfaces (interrupt
>    handling, router device type checks, bus walks, and teardown).
> 3. Decouples PCIe NHI and Intel ICM support from the core framework into
>    an opt-in module (thunderbolt_pci.ko).
> 4. Makes struct tb_nhi_ops optional for simple drivers.
> 5. Introduces a standalone platform NHI driver (thunderbolt_platform.ko).
> 6. Improves link training timeouts and disconnect handling under dynamic
>    runtime conditions.
> 
> Overview of Changes
> ===================
> 
> 1. Standalone Core Bugfix (Patch 1)
>    - Fixes initialization order and error unwind paths in nhi_probe().
>      Initializes &nhi->lock and configures the DMA mask before enabling
>      interrupts to prevent race conditions with early interrupts, and
>      consolidates post-interrupt failure paths to invoke nhi_shutdown().
> 
> 2. Subsystem Interface Encapsulation (Patches 2-8)
>    In preparation for modularizing PCIe NHI support, several internal
>    abstractions are cleaned up to avoid leaking core internals across
>    module boundaries:
>    - Patch 2 renames core ring and NHI symbols to use standard tb_/tb_ring_
>      prefixes.
>    - Patch 3 internalizes non-MSI-X interrupt request and work handling
>      into nhi.c, allowing nhi_isr(), nhi_interrupt_work(), and
>      nhi_disable_interrupts() to become static, and drops the
>      .init_interrupts callback from struct tb_nhi_ops.
>    - Patch 4 encapsulates router type checking within switch.c by moving
>      tb_to_switch() out-of-line and introducing tb_switch_has_children(),
>      keeping struct device_type tb_switch_type private to switch.c.
>    - Patch 5 encapsulates the bus iteration for runtime resume completion
>      into domain.c as tb_domain_complete_rpm(), keeping tb_bus_type
>      private to domain.c.
>    - Patch 6 consolidates domain and NHI teardown into tb_nhi_remove(),
>      making nhi_shutdown() static and eliminating the need to export
>      tb_domain_remove() and nhi_shutdown().
>    - Patch 7 moves Intel ICM mailbox helpers (nhi_mailbox_cmd/mode) into
>      icm.c as static functions.
>    - Patch 8 decouples ICM probing from the NHI core by introducing an
>      optional .select_cm() hook in struct tb_nhi_ops.
> 
> 3. Modularizing PCIe NHI & Making Ops Optional (Patches 9-10)
>    - Patch 9 drops the hard "depends on PCI" from CONFIG_USB4, adds
>      CONFIG_USB4_PCI (defaulting to USB4) to build PCIe NHI and ICM as
>      thunderbolt_pci.ko, and exports the minimal set of remaining APIs.
>      Thanks to patches 2-8, internal structures like tb_bus_type and
>      tb_switch_type do not need to be exported.
>    - Patch 10 makes struct tb_nhi_ops completely optional by introducing
>      the TB_NHI_HAS_OP() helper macro and dropping the mandatory
>      "if (!nhi->ops)" check in tb_nhi_probe(), allowing platform drivers
>      to operate without any ops table.
> 
> 4. Platform NHI Driver (Patch 11)
>    - Introduces CONFIG_USB4_PLATFORM (thunderbolt_platform.ko), adding
>      support for memory-mapped USB4 NHIs via ACPI ("ACPI0015").
>    - Supports an optional dedicated wakeup interrupt from an always-on
>      power domain (registered via dev_pm_set_dedicated_wake_irq()),
>      necessary for SoCs where the primary NHI power domain is gated
>      during system sleep.
> 
> 5. Link Training and Disconnect Improvements (Patches 12-14)
>    - Patch 12 increases the port link training timeout in
>      tb_wait_for_port() from 1s to 2s to accommodate Phase 5 equalization
>      and retimer propagation delays across multi-retimer topologies
>      during wakeups.
>    - Patch 13 decouples TB_PORT_UNPLUGGED wait time from the overall 2s
>      link-up timeout, capping it to 400ms so genuine disconnects are
>      handled promptly.
>    - Patch 14 drops an unnecessary WARN_ON() in tb_disconnect_pci() when
>      userspace deauthorizes a router after a tunnel was already torn down.
> 
> Differences since v3
> ====================
> - Re-ordered the nhi_probe() error handling and race condition fix to
>   Patch 1 as a standalone bugfix with a Fixes: tag.
> - Decomposed the previous monolithic modularization patch into discrete
>   preparatory encapsulation patches (Patches 2-8):
>   * Internalized primary interrupt request and work into nhi.c.
>   * Encapsulated router type checks (tb_to_switch / tb_switch_has_children)
>     in switch.c.
>   * Encapsulated rpm_complete bus walk in domain.c.
>   * Consolidated teardown into tb_nhi_remove().
>   * Decoupled ICM mailbox helpers and probe logic.
> - Avoided exporting tb_bus_type, tb_switch_type, tb_domain_remove, and
>   nhi_shutdown in the PCIe modularization patch.
> - Added TB_NHI_HAS_OP() and made struct tb_nhi_ops optional (Patch 10).
> - In the platform driver (Patch 11):
>   * Wrapped wake_irq in a local driver structure (struct tb_nhi_platform)
>     instead of modifying include/linux/thunderbolt.h.
>   * Corrected wake IRQ registration order by setting wakeup capability
>     before dev_pm_set_dedicated_wake_irq().
>   * Added cleanup for sysfs wakeup nodes on error and device removal.
> 
> Testing
> =======
> This series has been tested on MediaTek ARM64 SoC platforms with an
> integrated platform USB4 NHI, verifying:
> - Cold boot, device discovery, and tunnel allocation (PCIe, USB3).
> - System/runtime suspend and wake-on-connect/disconnect/remote wakeup.
> - Link training across wakeups with dual-retimer topologies.
> - Concurrent sysfs deauthorization during disconnect events (verifying
>   absence of WARN_ON splats).
> - Modular builds with CONFIG_USB4=m, CONFIG_USB4_PCI=m, and
>   CONFIG_USB4_PLATFORM=m, as well as built-in configurations.
> 
> Chunfeng Yun (13):
>   thunderbolt: Fix error handling and unwind paths in nhi_probe()
>   thunderbolt: Prefix NHI core symbols with tb_ and tb_ring_
>   thunderbolt: Internalize non-MSI-X interrupt request and work in NHI
>     core
>   thunderbolt: Encapsulate router device type checks in switch.c
>   thunderbolt: Move rpm_complete bus walk to domain.c
>   thunderbolt: Consolidate domain and NHI teardown into tb_nhi_remove()
>   thunderbolt: Move ICM mailbox functions to icm.c
>   thunderbolt: Decouple ICM probe from NHI core via .select_cm hook
>   thunderbolt: Make nhi->ops optional
>   thunderbolt: Add platform NHI driver
>   thunderbolt: Increase the lane adapter link-up timeout value
>   thunderbolt: Decouple the waiting time of TB_PORT_UNPLUGGED and
>     TB_PORT_UP
>   thunderbolt: Drop WARN_ON() in tb_disconnect_pci()
> 
> Konrad Dybcio (1):
>   thunderbolt: Make PCIe NHI support opt-in

This is great material in general. There were points, I sent reply for them
separately.

I think the patch 1 and then the last 3 can be taken already through my
next tree as they should be independent on the rest of the series and
should be useful for others. Let me know what you think.

