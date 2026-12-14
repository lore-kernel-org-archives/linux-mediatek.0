Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A782606A31F
	for <linux-mediatek@archiver.kernel.org>; Mon, 14 Dec 2026 22:55:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=geHNdzJD;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UaSvrmEF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2JV37ljody40dnjWPpbTyBTAiUspN3TqEj+rlMYcbU8=; b=geHNdzJDdA0oulEdl0ajd16g5w
	UoHcXFjuPHvFqWX75MmTZzKWp9DVo0yFaGZUMVCyWMZ5smPcp7MQykpl/LO027czZca1sAvOuau/U
	v9Li1SyvrRQDaAgNfJpUOv4Y8/q+WKnP/V2qErLA+zeZuH4zNJ428lenp0sbt2mzsViSC8CQnMcWF
	p3wXmGkkvU+GZOQAZi/tdIIFN4I9vv/XIghYcMvqvQPXGyEPA4Atn8wc+SyaGWmMkTYDCC3Uh1jxj
	9ioKL0B1XnkLbElnT1hQcKjovjsKosAXQHAl//t+rtNsQBydOgwndwml6icWcOO5J5rRldod2Z30h
	usIqSMJw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdEwt-00000009671-0K9L;
	Mon, 14 Dec 2026 22:55:15 +0000
Received: from mgamail.intel.com ([192.198.163.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdEwp-0000000966Y-35aS;
	Mon, 14 Dec 2026 22:55:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797288912; x=1828824912;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=nNPkN20I6KhdfmrOqbhd1ZaSe40YMCSCWvJRLOvJ7z8=;
  b=UaSvrmEFZY/AJm5Wx2dLMXQNGLybYG8aPm+Ae3wfzJw1VuHuXxyOBwza
   5VPIt1cKIRGm8Bk2Ky7Q+laDk1Ky+dCRyDI6nGxnDYopyYD1qpHZzFXDn
   YV9XpCMr4baWGaLh3Qc6ZSAhms5CDnWNCTg3EHJhjtFBRzQF+iWDzA1gr
   F+GcA0xn1d7+hvSDVOBM/OegbIcHxRZRcSzj7ti0tL9GpeN7BppO0Dvit
   /vxnlF39ZgvtRBhxMRkHzsmwjIr0aIdLfP6iI7Dm/5Mn9my+FmVGBvyor
   uuKstMX3bbDcl5pl28//9s8ug0sjMm02zXLO8Q9DidniZB9ADM4IpgcfC
   g==;
X-CSE-ConnectionGUID: ioRjxzhFS7e6tfz2h9rJFw==
X-CSE-MsgGUID: W2032HxLS6y8R9AIYWhY7g==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="1093352"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="1093352"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 14:55:11 -0800
X-CSE-ConnectionGUID: 0qT+6e6iRh2seTUc1BQ71g==
X-CSE-MsgGUID: iYSSksGVS5i5cYBB5Mskiw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="16590604"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa005.jf.intel.com with ESMTP; 14 Dec 2026 14:55:07 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdEwh-00000000Hsf-3Qxb;
	Mon, 14 Dec 2026 22:55:03 +0000
Date: Tue, 15 Dec 2026 06:54:13 +0800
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
Subject: Re: [PATCH v7 2/5] media: platform: mediatek: Add MT8188 AIE face
 detection driver
Message-ID: <20261215064327.1iuX85gV-lkp@intel.com>
References: <20261209130227.1089985-3-justin.yeh@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209130227.1089985-3-justin.yeh@mediatek.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_145511_844581_3D7C2BDC 
X-CRM114-Status: GOOD (  10.60  )
X-Spam-Score: -3.7 (---)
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

[auto build test WARNING on 9506959bd8b31926e29de94eb4edadf4ff2b1653]

url:    https://github.com/intel-lab-lkp/linux/commits/Justin-Yeh/dt-bindings-media-mediatek-Add-MT8188-AIE/20261209-210203
base:   9506959bd8b31926e29de94eb4edadf4ff2b1653
patch link:    https://lore.kernel.org/r/20261209130227.1089985-3-justin.yeh%40mediatek.com
patch subject: [PATCH v7 2/5] media: platform: mediatek: Add MT8188 AIE face detection driver
config: s390-allmodconfig (https://download.01.org/0day-ci/archive/20261215/20261215064327.1iuX85gV-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 1058f33daddaa906d7b2bc7de985b161428b1190)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261215/20261215064327.1iuX85gV-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261215064327.1iuX85gV-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/media/platform/mediatek/aie/mtk_aie_v4l2.c:1256:23: warning: variable 'aie_debugfs_dump' set but not used [-Wunused-but-set-global]
    1256 | static struct dentry *aie_debugfs_dump, *aie_debugfs_trigger,
         |                       ^
>> drivers/media/platform/mediatek/aie/mtk_aie_v4l2.c:1256:42: warning: variable 'aie_debugfs_trigger' set but not used [-Wunused-but-set-global]
    1256 | static struct dentry *aie_debugfs_dump, *aie_debugfs_trigger,
         |                                          ^
>> drivers/media/platform/mediatek/aie/mtk_aie_v4l2.c:1257:3: warning: variable 'aie_debugfs_srcdata' set but not used [-Wunused-but-set-global]
    1257 |         *aie_debugfs_srcdata, *aie_debugfs_dstdata, *aie_debugfs_root;
         |          ^
>> drivers/media/platform/mediatek/aie/mtk_aie_v4l2.c:1257:25: warning: variable 'aie_debugfs_dstdata' set but not used [-Wunused-but-set-global]
    1257 |         *aie_debugfs_srcdata, *aie_debugfs_dstdata, *aie_debugfs_root;
         |                                ^
   4 warnings generated.


vim +/aie_debugfs_dump +1256 drivers/media/platform/mediatek/aie/mtk_aie_v4l2.c

  1255	
> 1256	static struct dentry *aie_debugfs_dump, *aie_debugfs_trigger,
> 1257		*aie_debugfs_srcdata, *aie_debugfs_dstdata, *aie_debugfs_root;
  1258	#endif
  1259	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

