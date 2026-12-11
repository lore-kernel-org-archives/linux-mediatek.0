Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A358606A31D
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 10:22:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0sZMWas4;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cr91Ui75
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3rX1NCeWdLEtpaXs0SiOvzCTu2DybkSfc9DfJcytthY=; b=0sZMWas48Q067gUYEHMLp+fllR
	+gq9P4Evhg1CiKF14KDo4nw6kbjxLaNJpqe4xYmng4qaglnHii3u4PeYBK8jVk5qTeWZl6K/lF02t
	pG9DzV8zOLRVAKnfPTtP3xkcpTgBQ6ehSfO1vIif5f8Xl8GEEFGijWuILjtpROnDaua0E2Q2PcDG/
	X90XyQX6NZ1pzWxPd2RnDhSx2BkPlDTaZfG9xwrDX9s51EfGwdfdws1ZLmWaRbekLArscwUJFylmT
	XvhQv0dmNYw5ghJFbDXk+/hyGOYmLAQunQSPeoV3DwRTtkxAlECYGPT7mIACW0M9yJKTdjaN+n7+3
	1OmWMIvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxlW-00000000P9G-0XlZ;
	Fri, 11 Dec 2026 10:22:14 +0000
Received: from mgamail.intel.com ([192.198.163.10])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxlS-00000000P7k-3wKw;
	Fri, 11 Dec 2026 10:22:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796984531; x=1828520531;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=3rX1NCeWdLEtpaXs0SiOvzCTu2DybkSfc9DfJcytthY=;
  b=cr91Ui75qe6+XudnVOUeDLjSIbhszEeawsEmq+ku3GUaa2TfVFoaw9XJ
   TBW4vPWaruvB7e4jPrdnp9J7K2bCFxESGL4WOYToY3lqQGHs5brQ6HL4J
   qnyMlI7C4o2Vn19gPJouUZBBFSJBLYfpa/Lx8Uq6oOdzvpqIr1w/HSnbl
   G5eZb4gxI0wfoDTQXUetZPkgFIIgChF4BGXUbT3rDkVT0usx5YVUYKSxg
   8o2DKq/6CsxdDZKOdWhUS+Y13kPHuBfwGmA4bNkbT1yoi5XvCFlZkiom0
   BXYKRRvpRfrTT/xJzQcloE9RWYV3BNDKe2ksVkk9mvp/wuUhUysPL1bi8
   w==;
X-CSE-ConnectionGUID: CPiiA/T9RmmyULkYLIglVA==
X-CSE-MsgGUID: 2FoTdK7+Q7K5EZpXp0LBFA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5892268"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5892268"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 02:22:08 -0800
X-CSE-ConnectionGUID: gqOZ0UtjQaS9oKaoqrTAug==
X-CSE-MsgGUID: gvaKb7FsS/GfxBuKTPO5BQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15839938"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa002.jf.intel.com with ESMTP; 11 Dec 2026 02:22:03 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbxlI-0000000090Z-3Y9S;
	Fri, 11 Dec 2026 10:22:00 +0000
Date: Fri, 11 Dec 2026 18:21:30 +0800
From: kernel test robot <lkp@intel.com>
To: Justin Yeh <justin.yeh@mediatek.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-media@vger.kernel.org,
	Fish Wu <fish.wu@mediatek.com>, Bo Kong <bo.kong@mediatek.com>,
	Project_Global_Chrome_Upstream_Group@mediatek.com,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, Justin Yeh <justin.yeh@mediatek.com>
Subject: Re: [PATCH v7 4/5] media: platform: mediatek: Add MT8188 AIE facial
 landmark support
Message-ID: <20261211180548.flcRjBK0-lkp@intel.com>
References: <20261209130227.1089985-5-justin.yeh@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209130227.1089985-5-justin.yeh@mediatek.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_022210_995025_7B4821DC 
X-CRM114-Status: GOOD (  12.49  )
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
config: sh-allyesconfig (https://download.01.org/0day-ci/archive/20261211/20261211180548.flcRjBK0-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261211/20261211180548.flcRjBK0-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261211180548.flcRjBK0-lkp@intel.com/

All warnings (new ones prefixed by >>):

   drivers/media/platform/mediatek/aie/mtk_aie_drv.c: In function 'aie_get_fld_result':
>> drivers/media/platform/mediatek/aie/mtk_aie_drv.c:3581:1: warning: the frame size of 1692 bytes is larger than 1280 bytes [-Wframe-larger-than=]
    3581 | }
         | ^


vim +3581 drivers/media/platform/mediatek/aie/mtk_aie_drv.c

  3547	
  3548	void aie_get_fld_result(struct mtk_aie_dev *fd, struct aie_enq_info *aie_cfg,
  3549				struct v4l2_mtk_aie_result *res)
  3550	{
  3551		int i = 0, j = 0;
  3552		u16 *out_parsing = NULL;
  3553		u8 fld_rlt[FLD_MAX_FRAME][FLD_OUTPUT_SIZE];
  3554	
  3555		memcpy(fld_rlt, fd->fld_para->fld_output_va, sizeof(fld_rlt));
  3556	
  3557		for (j = 0; j < aie_cfg->fld_face_num; j++) {
  3558			out_parsing = (unsigned short *)&fld_rlt[j][0];
  3559			for (i = 0; i < FLD_CUR_LANDMARK; i++) {
  3560				res->fld[j].landmark[i].x = *out_parsing;
  3561				res->fld[j].landmark[i].y =
  3562					*(out_parsing + 1);
  3563	
  3564				if (i % 2)
  3565					out_parsing = out_parsing + 6;
  3566				else
  3567					out_parsing = out_parsing + 2;
  3568			}
  3569			out_parsing = (unsigned short *)&fld_rlt[j][0];
  3570			if (FLD_CUR_LANDMARK % 2)
  3571				out_parsing =
  3572					out_parsing + ((FLD_CUR_LANDMARK + 1) / 2) * 8;
  3573			else
  3574				out_parsing = out_parsing + (FLD_CUR_LANDMARK / 2) * 8;
  3575	
  3576			res->fld[j].rop = *out_parsing;
  3577			res->fld[j].rip = *(out_parsing + 1);
  3578			res->fld[j].confidence = *(out_parsing + 2);
  3579			res->fld[j].blink_score = *(out_parsing + 3);
  3580		}
> 3581	}

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

