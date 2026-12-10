Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56D73606A338
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 11:45:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BDYvBbZx;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hbyVMVD3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/Mtw8xbMaX0Nt3X/PVfEFb6xcuVWy06cn3/zgykACzA=; b=BDYvBbZxKnlr6JED9jdTsuKJzh
	DPgmT9eVnzZHXoPiWoOosuD8i/HN0/5qtyN4pd5Qd6E0kgw6VHA9iZ5nJ4E+lzklA15ZmXtm0V8sI
	u4z6EYRJvtX8UgdmsgjgAa6r8E986xzaxloLhbVg+nW/RXFdTZXD9WZvFRfESrkOZw8mtH6UlNOSW
	cqzIIh51cqYygQ+e3oCjx28qK04dOKCtRHzf7QgS4Zz4PQAYRV3hoolkFK8Ugx1FtCxNM8WqURJXe
	5iSs1YTBwKNwYaCuoxdd/eXr6BG6LyHPeN1umNfwTiCYpbwjT2CXvcfQv8gfAKcNG+F5Bvy0ynDuT
	Sjzd1aQg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcax-0000000Epiu-0JH9;
	Thu, 10 Dec 2026 11:45:55 +0000
Received: from mgamail.intel.com ([198.175.65.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcat-0000000EpiM-3ezD;
	Thu, 10 Dec 2026 11:45:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796903152; x=1828439152;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=/Mtw8xbMaX0Nt3X/PVfEFb6xcuVWy06cn3/zgykACzA=;
  b=hbyVMVD3vvRoXAIVKl8fdz54lV8Rvn2nf/0giUdvx1SCBMgMRPwwm36y
   jubj9nBfqY2zIQrqMdssVETHaiyvF83WqMH6cgW1tFX7iXam1EqYTEh2K
   lO/aSa/gZFXG0O15eJ16FMxrFOHWo6vEr7A+RAtlp2zCGv0Tm+aiT77A1
   Q7GlhnRHdj/aKSsdjZc7GCyw3vZSzHQBMkTz7gP7FPyXLSm9dISwpfpII
   TLZL8qMJahU0ojAdM8DJ/gRBsYVuxkaCNKk/gZdexIu36hSTBfonwzahS
   Q9bZHOlEFJmvZdMvSHrmxM0IaZy5Kc6S+NJ/6+E6KiuJuntqnLHNQSbnQ
   w==;
X-CSE-ConnectionGUID: diVwOSJQT6WEaBazJ3hLrA==
X-CSE-MsgGUID: Hl5Gpnk8Qu2gyIO2CZTLBA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5816652"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5816652"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 03:45:51 -0800
X-CSE-ConnectionGUID: QL4BscOsQ0yw8zC/vUhm6Q==
X-CSE-MsgGUID: lkbCUoGyQJ2rdMhRJkQ+GQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="16173062"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa010.fm.intel.com with ESMTP; 10 Dec 2026 03:45:46 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbcal-000000005ux-0Txy;
	Thu, 10 Dec 2026 11:45:43 +0000
Date: Thu, 10 Dec 2026 19:45:16 +0800
From: kernel test robot <lkp@intel.com>
To: Rosen Penev <rosenp@gmail.com>, Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Kalle Valo <kvalo@kernel.org>,
	Stanislaw Gruszka <sgruszka@redhat.com>
Cc: oe-kbuild-all@lists.linux.dev, Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>, linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH mt76-fixes v1 4/9] wifi: mt76: mt76x02u: stop USB
 register access after bus hang
Message-ID: <20261210193936.i8gcNiK1-lkp@intel.com>
References: <20261210001619.110708-5-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210001619.110708-5-rosenp@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_034552_012728_D89F7CA6 
X-CRM114-Status: GOOD (  14.82  )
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

Hi Rosen,

kernel test robot noticed the following build errors:

[auto build test ERROR on wireless/main]
[also build test ERROR on linus/master v7.4-rc6]
[cannot apply to wireless-next/main next-20261209]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Rosen-Penev/wifi-mt76-mt76x02-keep-frames-with-a-bad-FCS-away-from-the-station/20261209-161611
base:   https://git.kernel.org/pub/scm/linux/kernel/git/wireless/wireless.git main
patch link:    https://lore.kernel.org/r/20261210001619.110708-5-rosenp%40gmail.com
patch subject: [PATCH mt76-fixes v1 4/9] wifi: mt76: mt76x02u: stop USB register access after bus hang
config: x86_64-rhel-9.4-bpf (https://download.01.org/0day-ci/archive/20261210/20261210193936.i8gcNiK1-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261210/20261210193936.i8gcNiK1-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261210193936.i8gcNiK1-lkp@intel.com/

All errors (new ones prefixed by >>):

   drivers/net/wireless/mediatek/mt76/mt76x2/usb.c: In function 'mt76x2u_resume':
>> drivers/net/wireless/mediatek/mt76/mt76x2/usb.c:126:9: error: 'mdev' undeclared (first use in this function); did you mean 'dev'?
     126 |         mdev->usb.ctrl_timeout = mt76x02u_ctrl_timeout;
         |         ^~~~
         |         dev
   drivers/net/wireless/mediatek/mt76/mt76x2/usb.c:126:9: note: each undeclared identifier is reported only once for each function it appears in


vim +126 drivers/net/wireless/mediatek/mt76/mt76x2/usb.c

   112	
   113	static int __maybe_unused mt76x2u_resume(struct usb_interface *intf)
   114	{
   115		struct mt76x02_dev *dev = usb_get_intfdata(intf);
   116		int err;
   117	
   118		err = mt76u_resume_rx(&dev->mt76);
   119		if (err < 0)
   120			goto err;
   121	
   122		err = mt76x2u_init_hardware(dev);
   123		if (err < 0)
   124			goto err;
   125	
 > 126		mdev->usb.ctrl_timeout = mt76x02u_ctrl_timeout;
   127	
   128		return 0;
   129	
   130	err:
   131		mt76x2u_cleanup(dev);
   132		return err;
   133	}
   134	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

