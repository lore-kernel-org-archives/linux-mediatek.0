Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7DE1606A32E
	for <linux-mediatek@archiver.kernel.org>; Thu, 17 Dec 2026 03:29:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fAG3e878;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=d0Lyyl3M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=G4prNHD/BftmBxLdhhmPweazTs1UTS15qpSBG/xjttE=; b=fAG3e878abZM/KGUBkgWGKd9fq
	uCyGUrncctXMWXaexgDUnKUhqVlYN0T5N1Vb0vwU77UGipJS2L1y/ijgoRASON8Yh2fLP3Wfrv+2Q
	xq57MicfQuTGqHntAiLbwfTZAUZ/ULYYBMYjr7LDLIpUmQIf5QRTZIKlFnBiDtYMtSTk8diAGOnLt
	zLyLO3AI8+6P9/1kIQeG1j47CmT1YtPlboFJWb7K2IY0p5acS7UruLryjhQc4xGnDCs4c4S+tlRXa
	A4TF8fmQpb6pWBGnfWUFaXFMUHlqxujuotc1csbPnFhGPCjoCKBZQpr6eNr1BTt1Rj3lTziSQMb3W
	7DMKwJaw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe2B5-0000000Fd2j-3JJx;
	Thu, 17 Dec 2026 03:29:11 +0000
Received: from mgamail.intel.com ([198.175.65.20])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe2B0-0000000Fd22-3KMU;
	Thu, 17 Dec 2026 03:29:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797478147; x=1829014147;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=G4prNHD/BftmBxLdhhmPweazTs1UTS15qpSBG/xjttE=;
  b=d0Lyyl3MLnbL+zsn2++fghEBDjTf+NyxNUyy+Xlk3WBDlzSMZQ6uAF8g
   bvW6B/15pX9PRlvNq9xqXZq9IjCDaJh6nJoJvC6SbqPqk9bcsHTOBkRSU
   O7ECj55faT85K0vjPvEcDutYvSOYRT+07Xg3YEe+0ptrjk4ySpSFLeTRE
   LmH0BZAzhc2HFYCXEArnm+jj/wgalk3b1g1cLu5F505SBvkYeluIibAGG
   2CXwelH+0ejNY/fUz/6SrlFj1/2U8whSeSATH0is1y36NTXJ1S51xWnz2
   PlSuuyztqeGnBHZKolfpxCxju3c6+EQkimz4/Maw7gIadhUbyKavfbI5n
   g==;
X-CSE-ConnectionGUID: PTUjXJqwT3S5svdN88EMCA==
X-CSE-MsgGUID: 5zYBTYYaT0ijY3LRI2UYbg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6633354"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6633354"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 19:29:06 -0800
X-CSE-ConnectionGUID: KjcuhM88TRO/LvUxcQfnMw==
X-CSE-MsgGUID: 3y0kkmyZRe+UfE5zMwWy4w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18239655"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa010.fm.intel.com with ESMTP; 16 Dec 2026 19:29:02 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xe2At-00000000MGx-3xOM;
	Thu, 17 Dec 2026 03:28:59 +0000
Date: Thu, 17 Dec 2026 11:28:30 +0800
From: kernel test robot <lkp@intel.com>
To: Justin Yeh <justin.yeh@mediatek.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-media@vger.kernel.org,
	Project_Global_Chrome_Upstream_Group@mediatek.com,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, Justin Yeh <justin.yeh@mediatek.com>
Subject: Re: [PATCH v8 2/5] media: platform: mediatek: Add MT8188 AIE face
 detection driver
Message-ID: <20261217111836.UrsmM4ng-lkp@intel.com>
References: <20261216103924.1202381-3-justin.yeh@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216103924.1202381-3-justin.yeh@mediatek.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_192907_648504_7992C1FF 
X-CRM114-Status: GOOD (  13.52  )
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
config: sh-allmodconfig (https://download.01.org/0day-ci/archive/20261217/20261217111836.UrsmM4ng-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261217/20261217111836.UrsmM4ng-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261217111836.UrsmM4ng-lkp@intel.com/

All warnings (new ones prefixed by >>):

   In file included from include/linux/io.h:12,
                    from drivers/media/platform/mediatek/aie/mtk_aie.h:10,
                    from drivers/media/platform/mediatek/aie/mtk_aie_drv.c:9:
   drivers/media/platform/mediatek/aie/mtk_aie_drv.c: In function 'aie_execute_face_attr':
>> drivers/media/platform/mediatek/aie/mtk_aie_drv.c:2323:54: warning: right shift count >= width of type [-Wshift-count-overflow]
    2323 |                 writel((u32)(fd->reg_cfg.yuv2rgb_adr >> 32),
         |                                                      ^~
   arch/sh/include/asm/io.h:30:83: note: in definition of macro '__raw_writel'
      30 | #define __raw_writel(v,a)       (__chk_io_ptr(a), *(volatile u32 __force *)(a) = (v))
         |                                                                                   ^
   arch/sh/include/asm/io.h:45:66: note: in expansion of macro 'ioswabl'
      45 | #define writel_relaxed(v,c)     ((void)__raw_writel((__force u32)ioswabl(v),c))
         |                                                                  ^~~~~~~
   arch/sh/include/asm/io.h:55:43: note: in expansion of macro 'writel_relaxed'
      55 | #define writel(v,a)             ({ wmb(); writel_relaxed((v),(a)); })
         |                                           ^~~~~~~~~~~~~~
   drivers/media/platform/mediatek/aie/mtk_aie_drv.c:2323:17: note: in expansion of macro 'writel'
    2323 |                 writel((u32)(fd->reg_cfg.yuv2rgb_adr >> 32),
         |                 ^~~~~~
   drivers/media/platform/mediatek/aie/mtk_aie_drv.c:2325:49: warning: right shift count >= width of type [-Wshift-count-overflow]
    2325 |                 writel((u32)(fd->reg_cfg.rs_adr >> 32),
         |                                                 ^~
   arch/sh/include/asm/io.h:30:83: note: in definition of macro '__raw_writel'
      30 | #define __raw_writel(v,a)       (__chk_io_ptr(a), *(volatile u32 __force *)(a) = (v))
         |                                                                                   ^
   arch/sh/include/asm/io.h:45:66: note: in expansion of macro 'ioswabl'
      45 | #define writel_relaxed(v,c)     ((void)__raw_writel((__force u32)ioswabl(v),c))
         |                                                                  ^~~~~~~
   arch/sh/include/asm/io.h:55:43: note: in expansion of macro 'writel_relaxed'
      55 | #define writel(v,a)             ({ wmb(); writel_relaxed((v),(a)); })
         |                                           ^~~~~~~~~~~~~~
   drivers/media/platform/mediatek/aie/mtk_aie_drv.c:2325:17: note: in expansion of macro 'writel'
    2325 |                 writel((u32)(fd->reg_cfg.rs_adr >> 32),
         |                 ^~~~~~
   drivers/media/platform/mediatek/aie/mtk_aie_drv.c:2327:49: warning: right shift count >= width of type [-Wshift-count-overflow]
    2327 |                 writel((u32)(fd->reg_cfg.fd_adr >> 32),
         |                                                 ^~
   arch/sh/include/asm/io.h:30:83: note: in definition of macro '__raw_writel'
      30 | #define __raw_writel(v,a)       (__chk_io_ptr(a), *(volatile u32 __force *)(a) = (v))
         |                                                                                   ^
   arch/sh/include/asm/io.h:45:66: note: in expansion of macro 'ioswabl'
      45 | #define writel_relaxed(v,c)     ((void)__raw_writel((__force u32)ioswabl(v),c))
         |                                                                  ^~~~~~~
   arch/sh/include/asm/io.h:55:43: note: in expansion of macro 'writel_relaxed'
      55 | #define writel(v,a)             ({ wmb(); writel_relaxed((v),(a)); })
         |                                           ^~~~~~~~~~~~~~
   drivers/media/platform/mediatek/aie/mtk_aie_drv.c:2327:17: note: in expansion of macro 'writel'
    2327 |                 writel((u32)(fd->reg_cfg.fd_adr >> 32),
         |                 ^~~~~~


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

