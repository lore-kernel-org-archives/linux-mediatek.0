Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E011606A327
	for <linux-mediatek@archiver.kernel.org>; Mon, 14 Dec 2026 04:41:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HjV08/NZ;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NC/NIpXv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QdWGIt5KiC7dlKj8/2JFgormHqKvd1sK2NZlOWDNwOo=; b=HjV08/NZdbpGsHtu0ntGIiUzJn
	bwskrv67lw5gNhDrZbJbfE3sbTfuAqfDK+LJMFuC3H9IzyglNjw9RBjQh+FKqwb6fAP4g4eeUq0UC
	fTO49SjTNYDuZz15zgXdGIHXbsbPMHVDQHkD1F3ddu8s8Mka0RvyvuYsV72GkeJcylJHA2dP4PJDs
	baikcazk5TpvG5ITBk6i5tOhN7aumKvaaiSfyMMX58BFJTTSYC71TRNQxUnZS/wb4a13KY2uV+6jH
	VMP/yA4GLFAlAA5x0KTNEMVtEYpzVFBCCl7OqRfeR9oHmN9+mLZzLoArBTFa3osARF1cV4gbCDUKy
	yg5gNTag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcxrw-00000006CxL-1E15;
	Mon, 14 Dec 2026 04:41:00 +0000
Received: from mgamail.intel.com ([198.175.65.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcxrs-00000006Cwv-3wTl;
	Mon, 14 Dec 2026 04:40:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797223257; x=1828759257;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=QdWGIt5KiC7dlKj8/2JFgormHqKvd1sK2NZlOWDNwOo=;
  b=NC/NIpXvrMj4ef/mhvnMf06ouAWatabiwqcld2cWk5zAiczqzhH6URIy
   tuV4VbyHAL75oSvfxe0vStjlji0WSCIXexqgkC05+2uSIziGy6N9OEDVa
   bzdzkXNnL9PXQUFT73U+1FGqWlW9qOZBLLkTkwxBGHb1mSQniFS1MMZQF
   ICpTZGbCVRyT2pvvGH6XFJ6T/xfdZh5WzwmaDG/eO9oXAc2jHessgtHoJ
   Ynhq41swdoYJEY/U6i1wnD0szgOmGJdvFW/OfykA7nONWPP9Xr+OUkraj
   DAAtkeyLTG6tVd4vDC9hOnkd7zzfCIH0z6VvJc975M0c4deC9mZkSEg1/
   w==;
X-CSE-ConnectionGUID: 98iWjc1yTHW3pGpaJIXLfw==
X-CSE-MsgGUID: KPekBKaMQ0S2RI+Fomeqjg==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6149120"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6149120"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 20:40:56 -0800
X-CSE-ConnectionGUID: IJvSZt9KRsKJITqy53idhw==
X-CSE-MsgGUID: dghu0cKBRrqgLM8tSO0Z2g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16668436"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa007.fm.intel.com with ESMTP; 13 Dec 2026 20:40:52 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcxrk-00000000G0d-3qxp;
	Mon, 14 Dec 2026 04:40:48 +0000
Date: Mon, 14 Dec 2026 12:40:44 +0800
From: kernel test robot <lkp@intel.com>
To: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>,
	Yong Wu <yong.wu@mediatek.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
	phone-devel@vger.kernel.org,
	Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Subject: Re: [PATCH 4/4] iommu/mediatek: Add MT6983 support
Message-ID: <20261214123133.gn4E7eZ1-lkp@intel.com>
References: <20261213-aries-iommu-v1-4-707362ad3b10@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213-aries-iommu-v1-4-707362ad3b10@yahoo.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_204057_046996_8610CA9E 
X-CRM114-Status: GOOD (  11.77  )
X-Spam-Score: -5.7 (-----)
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Venkat,

kernel test robot noticed the following build warnings:

[auto build test WARNING on b9e6e52465c9671bf006314041a9f8fd5277f9b1]

url:    https://github.com/intel-lab-lkp/linux/commits/Venkat-Yadlapati-via-B4-Relay/dt-bindings-memory-mediatek-smi-Add-MT6983/20261213-140409
base:   b9e6e52465c9671bf006314041a9f8fd5277f9b1
patch link:    https://lore.kernel.org/r/20261213-aries-iommu-v1-4-707362ad3b10%40yahoo.com
patch subject: [PATCH 4/4] iommu/mediatek: Add MT6983 support
config: nios2-allmodconfig (https://download.01.org/0day-ci/archive/20261214/20261214123133.gn4E7eZ1-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 11.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261214/20261214123133.gn4E7eZ1-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261214123133.gn4E7eZ1-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/iommu/mtk_iommu.c:2073:24: warning: conversion from 'long long unsigned int' to 'unsigned int' changes value from '4563402752' to '268435456' [-Woverflow]
    2073 |         { .iova_base = 0x110000000ULL, .size = SZ_512M },
         |                        ^~~~~~~~~~~~~~
   drivers/iommu/mtk_iommu.c:2074:24: warning: conversion from 'long long unsigned int' to 'unsigned int' changes value from '5100273664' to '805306368' [-Woverflow]
    2074 |         { .iova_base = 0x130000000ULL, .size = SZ_512M },
         |                        ^~~~~~~~~~~~~~
   drivers/iommu/mtk_iommu.c:2075:24: warning: conversion from 'long long unsigned int' to 'unsigned int' changes value from '5637144576' to '1342177280' [-Woverflow]
    2075 |         { .iova_base = 0x150000000ULL, .size = SZ_256M },
         |                        ^~~~~~~~~~~~~~
   drivers/iommu/mtk_iommu.c:2076:24: warning: conversion from 'long long unsigned int' to 'unsigned int' changes value from '5905580032' to '1610612736' [-Woverflow]
    2076 |         { .iova_base = 0x160000000ULL, .size = SZ_256M },
         |                        ^~~~~~~~~~~~~~


vim +2073 drivers/iommu/mtk_iommu.c

  2070	
  2071	static const struct mtk_iommu_iova_region mt6983_mm_iova_regions[] = {
  2072		{ .iova_base = 0, .size = MTK_IOMMU_IOVA_SZ_4G },
> 2073		{ .iova_base = 0x110000000ULL, .size = SZ_512M },
  2074		{ .iova_base = 0x130000000ULL, .size = SZ_512M },
  2075		{ .iova_base = 0x150000000ULL, .size = SZ_256M },
  2076		{ .iova_base = 0x160000000ULL, .size = SZ_256M },
  2077		[MT6983_VDEC_REGION] = { .iova_base = 0x20000000, .size = 0x12c00000 },
  2078	};
  2079	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

