Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0743F606A322
	for <linux-mediatek@archiver.kernel.org>; Tue, 15 Dec 2026 15:19:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=H19HEqh2;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZkL8r1eT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FG4Q1D5CuW7gf9eifbN5GjQyNVvfe6uEfcET1wv3rSc=; b=H19HEqh2xVeZJKwoCxJwrAiXHv
	iu7rb7QfBGHnM7vABxuUYutr6GpR5nIQiD3I+AktMjTTxonLqUjqbAqmflUYVR3xbi9BrQuMQW5lK
	0wCkeMvebcqW6Ut5jAqXQGYrjyjopoK7QJYe0TBqf+b2sw3/EPydqqx25Jpy0A461wwxiYLelOqwG
	kLNKwu/0pC4LIcTN+qmhIY032S2KMdxhHo/AT47mXTKILGX1rmAcbCMBAuKGu8R6ckTkZqARfLYO7
	O3MocnHwxP4P+BuP8/42WmPzFqeE1gLD7xRCospOZBtSm2g2FZm45LSMcQue0iBHGOVkhvw14xzfC
	EgThkEUA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUJS-0000000B0A1-2jKD;
	Tue, 15 Dec 2026 15:19:34 +0000
Received: from mgamail.intel.com ([192.198.163.16])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUJO-0000000B08d-0Ll4;
	Tue, 15 Dec 2026 15:19:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797347970; x=1828883970;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=FG4Q1D5CuW7gf9eifbN5GjQyNVvfe6uEfcET1wv3rSc=;
  b=ZkL8r1eTWnQ4tdPXFW2rIKz6q10nqkCHfPfEt2iRaQY56QQPta40/npk
   QckRMLft3/LDG/Y5gGmYjSQ+PdviofpndGKfXwAwb4KiZQq3ui7+JOMyh
   q4RGAJ0C6G5ksT9VU/yH0f79nXl8VhNN4oYhOz8suCecf1kw8FLpyNECc
   p6+Nrf3ODq92hzUXTys1/HsjB8KToHTfWURkdGgq3Kval3IQbAtBSDK//
   yZqyXSJHaA5lB+NsCjmwzF5JQYnzOMKQKuiHY/bqM0tj7nVgsldtbyTej
   CX5JPnGGRR0fZS1Z6qGQAf+jF/wCQXlRXMFbK5/RRGVe5GG49EZ5IiP/6
   A==;
X-CSE-ConnectionGUID: WR+wYkXOT3SR/qfRgxRSMw==
X-CSE-MsgGUID: GRvsgBZ8SrWLzL2VIirIRQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6423130"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6423130"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 07:19:28 -0800
X-CSE-ConnectionGUID: 4yi4oK0GT1asGlzOrFXSCA==
X-CSE-MsgGUID: yoTsSfShQwi/9PUKS+HqtA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="16945710"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa008.fm.intel.com with ESMTP; 15 Dec 2026 07:19:21 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdUJB-00000000JGt-2kNh;
	Tue, 15 Dec 2026 15:19:17 +0000
Date: Tue, 15 Dec 2026 23:18:28 +0800
From: kernel test robot <lkp@intel.com>
To: Geert Uytterhoeven <geert@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
	David Lechner <david@lechnology.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>, Nishanth Menon <nm@ti.com>,
	Santosh Shilimkar <ssantosh@kernel.org>,
	Michal Simek <monstr@monstr.eu>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Dong Aisheng <aisheng.dong@nxp.com>,
	Marek Vasut <marek.vasut+renesas@mailbox.org>,
	Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
	Wolfram Sang <wsa-dev@sang-engineering.com>,
	Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	linux-pm@vger.kernel.org, linux-clk@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org, arm-scmi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, linux-arm-msm@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	Geert Uytterhoeven <geert+renesas@glider.be>
Subject: Re: [PATCH treewide] pmdomain: Pass genpdspec to .attach_dev()
 callback
Message-ID: <20261215231242.4MT4KdDa-lkp@intel.com>
References: <20261211100733.562390-1-geert@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211100733.562390-1-geert@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_071930_303928_127EAD86 
X-CRM114-Status: GOOD (  11.76  )
X-Spam-Score: -5.9 (-----)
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Geert,

kernel test robot noticed the following build warnings:

[auto build test WARNING on next-20261210]
[cannot apply to geert-renesas-drivers/renesas-clk clk/clk-next geert-renesas-devel/next rockchip/for-next xilinx-xlnx/master rafael-pm/linux-next rafael-pm/bleeding-edge linus/master v7.4-rc6 v7.4-rc5 v7.4-rc4 v7.4-rc7]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Geert-Uytterhoeven/pmdomain-Pass-genpdspec-to-attach_dev-callback/20261211-110733
base:   next-20261210
patch link:    https://lore.kernel.org/r/20261211100733.562390-1-geert%40kernel.org
patch subject: [PATCH treewide] pmdomain: Pass genpdspec to .attach_dev() callback
config: arm64-allmodconfig (https://download.01.org/0day-ci/archive/20261215/20261215231242.4MT4KdDa-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 432a0c601f9dbe23e4409593f687fb4d472f7c53)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261215/20261215231242.4MT4KdDa-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261215231242.4MT4KdDa-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: drivers/pmdomain/xilinx/zynqmp-pm-domains.c:154 function parameter 'genpdspec' not described in 'zynqmp_gpd_attach_dev'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

