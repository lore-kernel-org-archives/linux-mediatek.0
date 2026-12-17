Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 804A5606A687
	for <linux-mediatek@archiver.kernel.org>; Thu, 17 Dec 2026 19:31:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AuFnihBg;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=A07v+bFa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=J+s/9Lwuo4TwaO3Th+PvIZeYAzHsTKpgawCH0qREqi4=; b=AuFnihBg6IKoowF3LseDz/pehS
	WVhj130oUFlPC4tW2CT0pZkei2/6i1c6xNsTtUswOjyUGrTH5Mn9pPQW54bzBdH2kJ41vXDj/U9nC
	bi56y/9BqXLPDg6Lo9tqHB0Nak29Ey+vlcOCEkVPb3/HQMshrl0mlrZRhrGQ6wDJKhPSiS20vyayq
	AwMVhsdaf5vDj/2U366KTIXoqE8Q1mK1CH7m2TXWMtlEi+NHcyvSvv5iI4huRSqRE3k8Prosg7PBU
	+Y0sFGsUy5x9onXueJ6OqSQiUQFfMkb23HfpXsTVMfCcXWWF8te0qkTkQQLiD1vkNtsICGhJdDmKu
	TB9uzifA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHC8-00000000GMe-0oAB;
	Thu, 17 Dec 2026 19:31:16 +0000
Received: from mgamail.intel.com ([198.175.65.21])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHC3-00000000GLa-1KWy;
	Thu, 17 Dec 2026 19:31:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797535872; x=1829071872;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=J+s/9Lwuo4TwaO3Th+PvIZeYAzHsTKpgawCH0qREqi4=;
  b=A07v+bFalEW+6wZXahYT3SZyICZxFwaZXVF1MPATLZ+9ToJ+7tReZbuG
   UBA0yCoA4+xZnrn4nrqT+gd8Ms+YsdFgqC1YZxQjy6tjHfmvDLrEES4g2
   ajLwB1wcjjD2CjFN8InbJ8ENckCLWluH7VNVDXKGXPLY3UElp7AEXxAvF
   JZJtPrXBYPDLKzICCpqILJUkJhUc4oPrjDt9VO2J8OEChI4AxO6f0N7n2
   QCopJ4pFw8bQSA3k/M9ew/u+rKDHs32OPeMvdaScMqiIZ/83Xzdz6/eel
   aYJ29GntFNebWXyclTMvBT6ASgN30G8LdSf8sGlU2fTrn9xBwgTH3lqy6
   w==;
X-CSE-ConnectionGUID: RejvqceZRjSKZIOkgNzgXQ==
X-CSE-MsgGUID: f64k53n0S5iH8nGAFdBIMA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6812170"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6812170"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 11:31:09 -0800
X-CSE-ConnectionGUID: lnklAXVOQEy5CYmMvMl11Q==
X-CSE-MsgGUID: iq36iQX3R4mWg2Fex7lfRQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17533355"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa005.jf.intel.com with ESMTP; 17 Dec 2026 11:31:00 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeHBo-00000000OEv-2QWC;
	Thu, 17 Dec 2026 19:30:56 +0000
Date: Fri, 18 Dec 2026 03:30:41 +0800
From: kernel test robot <lkp@intel.com>
To: Ilia Snezhkov via B4 Relay <devnull+iasnezhkov.gmail.com@kernel.org>,
	lgirdwood@gmail.com, broonie@kernel.org
Cc: oe-kbuild-all@lists.linux.dev, perex@perex.cz, tiwai@suse.com,
	matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com,
	linux-sound@vger.kernel.org, linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 1/2] ASoC: mediatek: mtk-btcvsd: back PCM runtime with
 managed vmalloc buffer
Message-ID: <20261218032344.zVlcjb88-lkp@intel.com>
References: <20261217000841.23794-2-iasnezhkov@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217000841.23794-2-iasnezhkov@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_113111_435426_F1265428 
X-CRM114-Status: GOOD (  12.13  )
X-Spam-Score: -5.4 (-----)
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

Hi Ilia,

kernel test robot noticed the following build errors:

[auto build test ERROR on broonie-sound/for-next]
[also build test ERROR on broonie-spi/for-next tiwai-sound/for-next tiwai-sound/for-linus linus/master v7.4-rc7 next-20261217]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Ilia-Snezhkov-via-B4-Relay/ASoC-mediatek-mtk-btcvsd-back-PCM-runtime-with-managed-vmalloc-buffer/20261217-000842
base:   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-next
patch link:    https://lore.kernel.org/r/20261217000841.23794-2-iasnezhkov%40gmail.com
patch subject: [PATCH 1/2] ASoC: mediatek: mtk-btcvsd: back PCM runtime with managed vmalloc buffer
config: sh-allyesconfig (https://download.01.org/0day-ci/archive/20261218/20261218032344.zVlcjb88-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261218/20261218032344.zVlcjb88-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261218032344.zVlcjb88-lkp@intel.com/

All errors (new ones prefixed by >>):

>> sound/soc/mediatek/common/mtk-btcvsd.c:1258:10: error: 'const struct snd_soc_component_driver' has no member named 'pcm_construct'
    1258 |         .pcm_construct  = mtk_btcvsd_pcm_construct,
         |          ^~~~~~~~~~~~~
>> sound/soc/mediatek/common/mtk-btcvsd.c:1258:27: error: initialization of 'int (*)(struct snd_soc_component *)' from incompatible pointer type 'int (*)(struct snd_soc_component *, struct snd_soc_pcm_runtime *)' [-Wincompatible-pointer-types]
    1258 |         .pcm_construct  = mtk_btcvsd_pcm_construct,
         |                           ^~~~~~~~~~~~~~~~~~~~~~~~
   sound/soc/mediatek/common/mtk-btcvsd.c:1258:27: note: (near initialization for 'mtk_btcvsd_snd_platform.fixup_controls')
   sound/soc/mediatek/common/mtk-btcvsd.c:1247:12: note: 'mtk_btcvsd_pcm_construct' declared here
    1247 | static int mtk_btcvsd_pcm_construct(struct snd_soc_component *component,
         |            ^~~~~~~~~~~~~~~~~~~~~~~~


vim +1258 sound/soc/mediatek/common/mtk-btcvsd.c

  1254	
  1255	static const struct snd_soc_component_driver mtk_btcvsd_snd_platform = {
  1256		.name		= BTCVSD_SND_NAME,
  1257		.probe		= mtk_btcvsd_snd_component_probe,
> 1258		.pcm_construct	= mtk_btcvsd_pcm_construct,
  1259		.open		= mtk_pcm_btcvsd_open,
  1260		.close		= mtk_pcm_btcvsd_close,
  1261		.hw_params	= mtk_pcm_btcvsd_hw_params,
  1262		.hw_free	= mtk_pcm_btcvsd_hw_free,
  1263		.prepare	= mtk_pcm_btcvsd_prepare,
  1264		.trigger	= mtk_pcm_btcvsd_trigger,
  1265		.pointer	= mtk_pcm_btcvsd_pointer,
  1266		.copy		= mtk_pcm_btcvsd_copy,
  1267	};
  1268	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

