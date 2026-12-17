Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 324FF606A31D
	for <linux-mediatek@archiver.kernel.org>; Thu, 17 Dec 2026 08:12:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XvI6Wyo9;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iidXnp/R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QsBlwbrofB6I+IBMtuqmPekSi1RWvVU1/RgbbLsZ2qA=; b=XvI6Wyo9zYQkwcq+G3V2qtL/5S
	7HvL2q/dAhIKJaYEOXNjfCFTttIkky+tjODNKoux5E7v8DF23NgHW9NL5/m5zx6G5iWWv5+5axE+3
	eCXfjY/UFKWCK/4rZwN4v/4NHykNd2lp+rvH3Q/ZwEX5iYQNnyOZ0F+Ag6hPvoAqNWNEqAIE3d9eq
	87sVzCcZr+YCYhbSyW1fVYrnvKw7GjF+6bChWCZTKP7fRC7yn4DRgIS/dqHrcBzNz9/FAwTZsz5Bt
	9k1X4R2QBgPTuyUNrY2UFfvuvOnZzezCLigbcDVqZOnfj8Z9NrompmwUUpcoJi5TWuj17JpotlQn7
	cU0VBDsg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe6au-0000000G21p-2Xu3;
	Thu, 17 Dec 2026 08:12:08 +0000
Received: from mgamail.intel.com ([198.175.65.17])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe6ar-0000000G215-2pbL;
	Thu, 17 Dec 2026 08:12:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797495126; x=1829031126;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=QsBlwbrofB6I+IBMtuqmPekSi1RWvVU1/RgbbLsZ2qA=;
  b=iidXnp/RNzBHURr9gD8C6gdHb6M+IgDeU2APyI7W79Uf+fYzaK31hXbZ
   m9J6vAvCn41vADNhtfM62sDduLvXf+anhNng3oZ3yYbFM2bXEvRioot2H
   3/h+v2vjGFCnQ3ldnxeUK+b5IQEmrGbzBWfkcYg3C/2tNVAfkaUMULO52
   7WzZdqJpmd1bMjkOb8KhjBJil1WLWm0vjV/P3OdGj36I5eGfmQ5iWZeeO
   JyjzcDtubIyKw1Y/e3UzhKTq8GHenHg5V1g0ahF7VLT7aDM76K9zzVOg7
   JpjR0gHVui2ygycBsJz9qIs6TsvdQa1e8FMJXKHxXGIFkQSttWZG3UZ47
   w==;
X-CSE-ConnectionGUID: FyHSxOj6SeiQ4LRoGw0Vzw==
X-CSE-MsgGUID: btJuyU2yRVmljXqtBbEAnw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6611927"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6611927"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 00:12:04 -0800
X-CSE-ConnectionGUID: M91Ymrt3QQS9wvBpGjjDpA==
X-CSE-MsgGUID: ctDC0k/RQ1aAZOWoZQwnOQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17465232"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa008.jf.intel.com with ESMTP; 17 Dec 2026 00:12:01 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xe6ak-00000000Mdj-0Cz9;
	Thu, 17 Dec 2026 08:11:58 +0000
Date: Thu, 17 Dec 2026 16:11:15 +0800
From: kernel test robot <lkp@intel.com>
To: Justin Yeh <justin.yeh@mediatek.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	linux-media@vger.kernel.org,
	Project_Global_Chrome_Upstream_Group@mediatek.com,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, Justin Yeh <justin.yeh@mediatek.com>
Subject: Re: [PATCH v8 2/5] media: platform: mediatek: Add MT8188 AIE face
 detection driver
Message-ID: <20261217160342.fHelcXqz-lkp@intel.com>
References: <20261216103924.1202381-3-justin.yeh@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216103924.1202381-3-justin.yeh@mediatek.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_001205_812027_2AFAF699 
X-CRM114-Status: GOOD (  13.26  )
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

Hi Justin,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0]

url:    https://github.com/intel-lab-lkp/linux/commits/Justin-Yeh/dt-bindings-media-mediatek-Add-MT8188-AIE/20261216-183904
base:   25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
patch link:    https://lore.kernel.org/r/20261216103924.1202381-3-justin.yeh%40mediatek.com
patch subject: [PATCH v8 2/5] media: platform: mediatek: Add MT8188 AIE face detection driver
config: hexagon-allmodconfig (https://download.01.org/0day-ci/archive/20261217/20261217160342.fHelcXqz-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261217/20261217160342.fHelcXqz-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261217160342.fHelcXqz-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/media/platform/mediatek/aie/mtk_aie_drv.c:2323:40: warning: shift count >= width of type [-Wshift-count-overflow]
    2323 |                 writel((u32)(fd->reg_cfg.yuv2rgb_adr >> 32),
         |                                                      ^  ~~
   drivers/media/platform/mediatek/aie/mtk_aie_drv.c:2325:35: warning: shift count >= width of type [-Wshift-count-overflow]
    2325 |                 writel((u32)(fd->reg_cfg.rs_adr >> 32),
         |                                                 ^  ~~
   drivers/media/platform/mediatek/aie/mtk_aie_drv.c:2327:35: warning: shift count >= width of type [-Wshift-count-overflow]
    2327 |                 writel((u32)(fd->reg_cfg.fd_adr >> 32),
         |                                                 ^  ~~
   3 warnings generated.


vim +2323 drivers/media/platform/mediatek/aie/mtk_aie_drv.c

  2296	
  2297	/*
  2298	 * Start the FD or the attribute engine. Both modes program the same set of
  2299	 * registers; attribute mode is selected by passing nr_pyramid == 0.
  2300	 */
  2301	static void aie_execute_face_attr(struct mtk_aie_dev *fd, u32 nr_pyramid)
  2302	{
  2303		u32 loop_num, loop_reg_val;
  2304	
  2305		writel(0x0, fd->fd_base + AIE_START_REG);
  2306		if (nr_pyramid) {
  2307			writel(0x00000111, fd->fd_base + AIE_ENABLE_REG);
  2308			loop_num = FD_LOOP_NUM / 3 * nr_pyramid;
  2309			loop_reg_val = (loop_num << 8) | (nr_pyramid - 1);
  2310			writel(loop_reg_val, fd->fd_base + AIE_LOOP_REG);
  2311		} else {
  2312			writel(0x00000101, fd->fd_base + AIE_ENABLE_REG);
  2313			writel(0x00001A00, fd->fd_base + AIE_LOOP_REG);
  2314		}
  2315		writel(0x1, fd->fd_base + AIE_INT_EN_REG);
  2316		writel((u32)fd->reg_cfg.rs_adr, fd->fd_base + AIE_RS_CON_BASE_ADR_REG);
  2317		writel((u32)fd->reg_cfg.fd_adr, fd->fd_base + AIE_FD_CON_BASE_ADR_REG);
  2318		writel((u32)fd->reg_cfg.yuv2rgb_adr,
  2319		       fd->fd_base + AIE_YUV2RGB_CON_BASE_ADR_REG);
  2320	
  2321		if (fd->variant->hw_version == 31) {
  2322			/* The base address registers only hold the low 32 bits. */
> 2323			writel((u32)(fd->reg_cfg.yuv2rgb_adr >> 32),
  2324			       fd->fd_base + AIE_YUV2RGB_CON_BASE_ADR_MSB);
  2325			writel((u32)(fd->reg_cfg.rs_adr >> 32),
  2326			       fd->fd_base + AIE_RS_CON_BASE_ADR_MSB);
  2327			writel((u32)(fd->reg_cfg.fd_adr >> 32),
  2328			       fd->fd_base + AIE_FD_CON_BASE_ADR_MSB);
  2329		}
  2330	
  2331		writel(0x1, fd->fd_base + AIE_START_REG);
  2332	}
  2333	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

