Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78E8F606A31A
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 02:19:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Zhw4Jf8s;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AwGGuuqM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=o4Y1d09/MmkbN9SABE8FyJ2Ww4YwGku2Esw3zIgTdh0=; b=Zhw4Jf8sGqdE6QmVyp/OYPles/
	yvGZD/ZBdrJ/wK6PEhD5E6zwrTzfwboaaZA4Pzba+mrE+zu0+UQlmFotigd4c6eT8jP1iGPbDVxT3
	ORLmd45J5LdlBa8IslsgLe83nc/jx9UeaCg+htJz2GXOOogDB3lSraQOZaqneKTrkj2NKkJyaNg86
	pgapl0VsgmVVLHfOdurvlSCtkMnlEjTPeYVHDsxF6N3fMmmp0z/z1A+BM6n1pOJsXXPgVnMq/NzlX
	oVtGbEv/yzOpFLuKpgsU77rDgCRXNJImWsCnJklhcJ1qJKq6SjB82TnkLfVIa2RTYf8DgYzyUtl5R
	Gmcm/8xw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbqEK-0000000H5R0-04qG;
	Fri, 11 Dec 2026 02:19:28 +0000
Received: from mgamail.intel.com ([192.198.163.17])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbqEF-0000000H5QW-2BX1;
	Fri, 11 Dec 2026 02:19:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796955564; x=1828491564;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=o4Y1d09/MmkbN9SABE8FyJ2Ww4YwGku2Esw3zIgTdh0=;
  b=AwGGuuqMNpjul0Ktwc7rwnMMBfss+U1sg33YEQXJhp/xRgux3N+AbiPA
   MU/+F/GwxumCK7MCPnpg2jXyFRh08sF7J9Rh7ZuHsoJEJvCrgb8PpX5Pf
   D6DSSy96Cml990CzOZJVelBMq92igiQEKScRWDganyyId1Kc2smMu57N8
   mPjevENzp/AtYEOjbZP1JUK6WsxtG+NpB9CFgNydxQ1LmduI2s6zP6x+5
   gr3jgUqWzUrKhXFAHAfJYgsVQiZspmNVHRxM4fimy62cfnkUHtOTrvd3y
   wV63r2gKTTiOFM/Qt9zxRzyZD+UfZpleVqs5+iwAnHuNmwI2PsUbmYhLk
   w==;
X-CSE-ConnectionGUID: Ww+se3uTSPC5UgVNag39AA==
X-CSE-MsgGUID: B+Be5yDGSJmVQpePh9eXaw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5988483"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5988483"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 18:19:20 -0800
X-CSE-ConnectionGUID: P1v816XVTHC3bMBnT0kKWw==
X-CSE-MsgGUID: cK7YcyVkThuIHdUv8ZwNKQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15538219"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa004.jf.intel.com with ESMTP; 10 Dec 2026 18:19:17 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbqE6-0000000084N-3fQq;
	Fri, 11 Dec 2026 02:19:14 +0000
Date: Fri, 11 Dec 2026 10:18:55 +0800
From: kernel test robot <lkp@intel.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	lgirdwood@gmail.com
Cc: oe-kbuild-all@lists.linux.dev, broonie@kernel.org, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH v13 2/2] regulator: Add support for MediaTek MT6373 SPMI
 PMIC Regulators
Message-ID: <20261211100703.soZocjxc-lkp@intel.com>
References: <20261210101219.9931-3-angelogioacchino.delregno@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210101219.9931-3-angelogioacchino.delregno@collabora.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_181923_592022_F4031729 
X-CRM114-Status: GOOD (  10.88  )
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

Hi AngeloGioacchino,

kernel test robot noticed the following build warnings:

[auto build test WARNING on broonie-regulator/for-next]
[also build test WARNING on linus/master v7.4-rc6 next-20261210]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/AngeloGioacchino-Del-Regno/regulator-dt-bindings-Document-MediaTek-MT6373-PMIC-Regulators/20261210-111218
base:   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/regulator.git for-next
patch link:    https://lore.kernel.org/r/20261210101219.9931-3-angelogioacchino.delregno%40collabora.com
patch subject: [PATCH v13 2/2] regulator: Add support for MediaTek MT6373 SPMI PMIC Regulators
config: m68k-allyesconfig (https://download.01.org/0day-ci/archive/20261211/20261211100703.soZocjxc-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261211/20261211100703.soZocjxc-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261211100703.soZocjxc-lkp@intel.com/

All warnings (new ones prefixed by >>):

   drivers/regulator/mt6373-regulator.c: In function 'mt6373_buck_write_secure':
>> drivers/regulator/mt6373-regulator.c:403:13: warning: unused variable 'key' [-Wunused-variable]
     403 |         u16 key;
         |             ^~~


vim +/key +403 drivers/regulator/mt6373-regulator.c

   400	
   401	static int mt6373_buck_write_secure(struct regmap *map, u16 reg, u16 mask, u16 val)
   402	{
 > 403		u16 key;
   404		int ret;
   405	
   406		guard(mutex)(&mt6373_buck_top_lock);
   407	
   408		ret = mt6373_buck_unlock(map, true);
   409		if (ret)
   410			return ret;
   411	
   412		ret = regmap_update_bits(map, reg, mask, val);
   413	
   414		mt6373_buck_unlock(map, false);
   415		return ret;
   416	}
   417	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

