Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 290EE606A327
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 05:20:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xWRjW44y;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=btXBdr1b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8QNecDPv5IP5IJtZC8samA2dMqLLx+1gHlNKN1+adyM=; b=xWRjW44y0UJCyoqnJp1FIwcfsh
	Vkrn5bRgWl7u3I4h4FRwpLFs1fDGVf/5ZNUwrBGMbSx/trAJoPntCSV0ROeZhZsbvKRIY/dC8CEIf
	zg6vZf1fGzZsXDXkjNudlfTQqJCMsbOfBhrqiV0pz6zJ1x2R0H/F+ttS/8zrJw43HSSda7stz/J4P
	F7/EdkxB2tPD2ZuX8zWHLxCs8dP7nMht0oxEi0Ovs4VkUBJ8obApqLBDfuIUJEORnWZk7DTUiNSH0
	WsihaQth0lFXnrcwNEb2kAMg9zGc0CNR5OnVWk0otZBemB+s3PVVL76bhdDq6WbjjjHYzo3c6oSuy
	xSGYb7Bw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbt3h-0000000HJtq-2qwm;
	Fri, 11 Dec 2026 05:20:41 +0000
Received: from mgamail.intel.com ([198.175.65.17])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbt3f-0000000HJtQ-1SWX;
	Fri, 11 Dec 2026 05:20:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796966439; x=1828502439;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=8QNecDPv5IP5IJtZC8samA2dMqLLx+1gHlNKN1+adyM=;
  b=btXBdr1bMUAL42KsZD76ObyMppnzc/BVr5oIRCl2yK3Nrg/O0qdTHzYr
   4lsP57vjhLTLrx1/ei8H4U+A1bIv1XWT3GTUkdFHRCn0hrk3Pr7MVCV3V
   N1yUxDXS8KJJrDw4AIGEQ3VdKbf/H9cZE3AKntdmfY9cLCGAaFkZS8IFu
   Gra8vzhvgy4qu1DU6FAEvAs6vYH+7f9RwC6NOLMaEXE5JlKzcFxMvNZV7
   Yu3lW2wJfotDnZMHT9qdjDw5bHTzCHyJoNx4vEaWvefJ1REbrlB7AVMit
   vSm++mQeTUTLnQSzcZa0IaE+ylkhLuiuMvXDkGnrbBCxd0byqk1AdFN4Z
   g==;
X-CSE-ConnectionGUID: XiQDlCz/Sw6w+MFpgBYbBg==
X-CSE-MsgGUID: hPjqmIqaT1KQJRsgvaSKWA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5988789"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5988789"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 21:20:37 -0800
X-CSE-ConnectionGUID: 4rXvfWPvQqazJEys6UQStA==
X-CSE-MsgGUID: jtOKNEXlTtqucqyc6p0x5A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15681709"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa003.fm.intel.com with ESMTP; 10 Dec 2026 21:20:34 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbt3X-000000008Sp-0RVJ;
	Fri, 11 Dec 2026 05:20:31 +0000
Date: Fri, 11 Dec 2026 13:20:00 +0800
From: kernel test robot <lkp@intel.com>
To: Justin Yeh <justin.yeh@mediatek.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	linux-media@vger.kernel.org, Fish Wu <fish.wu@mediatek.com>,
	Bo Kong <bo.kong@mediatek.com>,
	Project_Global_Chrome_Upstream_Group@mediatek.com,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, Justin Yeh <justin.yeh@mediatek.com>
Subject: Re: [PATCH v7 4/5] media: platform: mediatek: Add MT8188 AIE facial
 landmark support
Message-ID: <20261211130640.cAJIuUdS-lkp@intel.com>
References: <20261209130227.1089985-5-justin.yeh@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209130227.1089985-5-justin.yeh@mediatek.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_212039_447541_327983D0 
X-CRM114-Status: GOOD (  10.16  )
X-Spam-Score: -5.2 (-----)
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Justin,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 9506959bd8b31926e29de94eb4edadf4ff2b1653]

url:    https://github.com/intel-lab-lkp/linux/commits/Justin-Yeh/dt-bindings-media-mediatek-Add-MT8188-AIE/20261209-210203
base:   9506959bd8b31926e29de94eb4edadf4ff2b1653
patch link:    https://lore.kernel.org/r/20261209130227.1089985-5-justin.yeh%40mediatek.com
patch subject: [PATCH v7 4/5] media: platform: mediatek: Add MT8188 AIE facial landmark support
config: hexagon-allmodconfig (https://download.01.org/0day-ci/archive/20261211/20261211130640.cAJIuUdS-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 1058f33daddaa906d7b2bc7de985b161428b1190)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261211/20261211130640.cAJIuUdS-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261211130640.cAJIuUdS-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/media/platform/mediatek/aie/mtk_aie_drv.c:3548:6: warning: stack frame size (1688) exceeds limit (1280) in 'aie_get_fld_result' [-Wframe-larger-than]
    3548 | void aie_get_fld_result(struct mtk_aie_dev *fd, struct aie_enq_info *aie_cfg,
         |      ^
   1 warning generated.


vim +/aie_get_fld_result +3548 drivers/media/platform/mediatek/aie/mtk_aie_drv.c

  3547	
> 3548	void aie_get_fld_result(struct mtk_aie_dev *fd, struct aie_enq_info *aie_cfg,

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

