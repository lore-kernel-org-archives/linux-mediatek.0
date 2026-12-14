Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23284606A31D
	for <linux-mediatek@archiver.kernel.org>; Mon, 14 Dec 2026 09:38:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fBMObPUt;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aZgy940Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2QCL0lo2+BwNZKZmP5+ZWqw9ON5HuWgEcu059pyHe+A=; b=fBMObPUt6iF4bLNPP3OIu0Ix4a
	dbZcMi3bJtrUY3KNBaYYI4OdZRn34hYuvi3Z5E2gTGXFDtHVe0whD3/yxcXXN1DYEO8Cc2m25LayO
	sN/qAGb3CQp6cmjQbObg+K9ct4en7gGlWlzqFgOZkB0g1sttWirh1E0djnHC8JnkrMydYZeX/cdAU
	nUgwYHflxUd8aJjT9vMK2cZUisEMPYMUv0zWKgxXy5LSZWp9+pUV2fpahgktQyTGozUZXV4N+ItlL
	c7LtXHpQQItwbWU9iFnBUf0LL14ozZvLWd9QIX3CVYDJ3e9mXlKkkwxS0GUTuDen6ocXzUkZnl2c6
	l2MLp5WQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2Vb-00000006xrA-3LAD;
	Mon, 14 Dec 2026 09:38:15 +0000
Received: from mgamail.intel.com ([198.175.65.12])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2VS-00000006xgF-3oPM;
	Mon, 14 Dec 2026 09:38:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797241087; x=1828777087;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=2QCL0lo2+BwNZKZmP5+ZWqw9ON5HuWgEcu059pyHe+A=;
  b=aZgy940YiKM/6qf0mm4HMdkj/PEeEW9aS9uq3/v9dxOWV551jLXnnQ3L
   150pWsAUtOQ2zXBlMrz2CVs5A7PjOiasy+9sMmDkaujKeZg2uCDkMGZcq
   bU7KKiTmz6rBOwDvZG6lMHKk96fjddFPtrJxjo4V9MkN3GpnSNsJ1f52x
   Zb4wq2OyYPdxhj0y3gXnNsaJYe1gT6EPl+FjyT+cZWpb0EEiQRkYbC93G
   3iHVVlH5zp8C68fpnOv3p9JmZdC3K9A5NkbmclFdjGuIaThqkx9h/drs3
   QhCmrW6rW8SkliD1OKYdir8lJhQO9ewxd/PLmxYMvfvivP2zngdAg6pMA
   g==;
X-CSE-ConnectionGUID: 0AhD11fmRDWbf7Ek8ex0pw==
X-CSE-MsgGUID: t8HnTmBWTV26skc1wVwY7A==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6179630"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6179630"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 01:37:18 -0800
X-CSE-ConnectionGUID: 68JYQBBmQ9OkCkW/AVnijA==
X-CSE-MsgGUID: 9rou/oDvRAaBrUiEc48y1w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16502378"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa008.fm.intel.com with ESMTP; 14 Dec 2026 01:37:13 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xd2UY-00000000GRH-2GOj;
	Mon, 14 Dec 2026 09:37:10 +0000
Date: Mon, 14 Dec 2026 17:36:58 +0800
From: kernel test robot <lkp@intel.com>
To: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>,
	Yong Wu <yong.wu@mediatek.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	iommu@lists.linux.dev, phone-devel@vger.kernel.org,
	Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Subject: Re: [PATCH 4/4] iommu/mediatek: Add MT6983 support
Message-ID: <20261214172627.OJICuau0-lkp@intel.com>
References: <20261213-aries-iommu-v1-4-707362ad3b10@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213-aries-iommu-v1-4-707362ad3b10@yahoo.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_013807_399804_79270C7F 
X-CRM114-Status: GOOD (  11.67  )
X-Spam-Score: -6.0 (------)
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
config: hexagon-allmodconfig (https://download.01.org/0day-ci/archive/20261214/20261214172627.OJICuau0-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261214/20261214172627.OJICuau0-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261214172627.OJICuau0-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/iommu/mtk_iommu.c:2076:17: warning: implicit conversion from 'unsigned long long' to 'dma_addr_t' (aka 'unsigned int') changes value from 5905580032 to 1610612736 [-Wconstant-conversion]
    2076 |         { .iova_base = 0x160000000ULL, .size = SZ_256M },
         |         ~              ^~~~~~~~~~~~~~
   drivers/iommu/mtk_iommu.c:2075:17: warning: implicit conversion from 'unsigned long long' to 'dma_addr_t' (aka 'unsigned int') changes value from 5637144576 to 1342177280 [-Wconstant-conversion]
    2075 |         { .iova_base = 0x150000000ULL, .size = SZ_256M },
         |         ~              ^~~~~~~~~~~~~~
   drivers/iommu/mtk_iommu.c:2074:17: warning: implicit conversion from 'unsigned long long' to 'dma_addr_t' (aka 'unsigned int') changes value from 5100273664 to 805306368 [-Wconstant-conversion]
    2074 |         { .iova_base = 0x130000000ULL, .size = SZ_512M },
         |         ~              ^~~~~~~~~~~~~~
   drivers/iommu/mtk_iommu.c:2073:17: warning: implicit conversion from 'unsigned long long' to 'dma_addr_t' (aka 'unsigned int') changes value from 4563402752 to 268435456 [-Wconstant-conversion]
    2073 |         { .iova_base = 0x110000000ULL, .size = SZ_512M },
         |         ~              ^~~~~~~~~~~~~~
   4 warnings generated.


vim +2076 drivers/iommu/mtk_iommu.c

  2070	
  2071	static const struct mtk_iommu_iova_region mt6983_mm_iova_regions[] = {
  2072		{ .iova_base = 0, .size = MTK_IOMMU_IOVA_SZ_4G },
  2073		{ .iova_base = 0x110000000ULL, .size = SZ_512M },
  2074		{ .iova_base = 0x130000000ULL, .size = SZ_512M },
  2075		{ .iova_base = 0x150000000ULL, .size = SZ_256M },
> 2076		{ .iova_base = 0x160000000ULL, .size = SZ_256M },
  2077		[MT6983_VDEC_REGION] = { .iova_base = 0x20000000, .size = 0x12c00000 },
  2078	};
  2079	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

