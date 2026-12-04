Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6976D606A322
	for <linux-mediatek@archiver.kernel.org>; Fri,  4 Dec 2026 14:42:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TmAVGdHF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ys3drU0p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=j5b1YJ5M0wk88aIK/7j5CENsPv2J+HXtC9RXqMUjElE=; b=TmAVGdHF1ILAbUEsvW9UqUBdiv
	pykGwFBUnOlNazS0+++B4VbdA+cR9zsTI2+w0QChtAx6JpzvPOGTBcoV8La6Z55RkSBkUZ5Ba85z3
	AFOZt7o1rKMGnHD/K+/M8TR0z7ieHx5nREjOkefeu3aRl+Ngos9XFK/Si73P+Wqlsj+pcbkMThIkL
	YhVlIV4uQ2oTUfgwE2WK12zbbCwnZ6skFo0Bk44KXBuPYJ7CjkcrJZONrynWgOAQzhvGd1VN/MYSO
	e+gVG65xT9nM73UHuFV10cSnPoz3CcgZ6xN4RdWyAULObq5dNOGP4zK39+d+4l3otXjgubQko5f1G
	kz5wVNtA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUUb-00000000eMm-3aXo;
	Fri, 04 Dec 2026 14:42:33 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUU5-00000000eKT-2QcL;
	Fri, 04 Dec 2026 14:42:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 08D8846050;
	Fri,  4 Dec 2026 14:42:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4A711F000C2;
	Fri,  4 Dec 2026 14:42:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796395320;
	bh=j5b1YJ5M0wk88aIK/7j5CENsPv2J+HXtC9RXqMUjElE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ys3drU0pYr4+dihnjbcIRyx+jSkXWkOm6Dq0WuqNzDpvW4SgF/tQr0KY+OGCGUdBv
	 g9KxXs0pcTctYKlsfuDv/hVGCy0cg33G+9Ia9jqwtVo5HWBVwbARB7RoIRBJt9gNZi
	 7J+HHd9Sl8TjaOa23pR2hPFHAe0NwspZY5iws2NiwMh2w76NjFGQsOnQRbbW9SuDqI
	 9UfyT4n+/Tjpi0Syc9OIJHiYlmC79qG2oK0hDemABWMwx1h4/qBPb3AjI9TrXda2Xo
	 VG4K7SVuNuY8XSvDAgsuXLBe8sngqVcTUpMuSDGkciPMjp8pyepKFx6hbrOCsi1rZN
	 +APHgXMVvJNZA==
Date: Fri, 4 Dec 2026 08:41:58 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Larisa Grigore <larisa.grigore@oss.nxp.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
	Stanley Jhu <chu.stanley@gmail.com>,
	Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>,
	linux-arm-kernel@lists.infradead.org,
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>,
	Stanley Jhu <stanleyjhu@google.com>,
	Chaotian Jing <chaotian.jing@mediatek.com>,
	Bean Huo <beanhuo@micron.com>, Chunyan Zhang <zhang.lyra@gmail.com>,
	linux-renesas-soc@vger.kernel.org,
	Peter Wang <peter.wang@mediatek.com>, Frank Li <Frank.Li@nxp.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	Pedro Sousa <pedrom.sousa@synopsys.com>, devicetree@vger.kernel.org,
	Bart Van Assche <bvanassche@acm.org>,
	linux-rockchip@lists.infradead.org, eballetb@redhat.com,
	clizzi@redhat.com, Orson Zhai <orsonzhai@gmail.com>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Ajay Neeli <ajay.neeli@amd.com>, NXP S32 Linux Team <s32@nxp.com>,
	linux-arm-msm@vger.kernel.org, aruizrui@redhat.com,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
	imx@lists.linux.dev, echanude@redhat.com,
	Can Guo <quic_cang@quicinc.com>,
	Asutosh Das <quic_asutoshd@quicinc.com>,
	linux-mediatek@lists.infradead.org, linux-scsi@vger.kernel.org,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Conor Dooley <conor+dt@kernel.org>, linux-kernel@vger.kernel.org,
	"Martin K. Petersen" <mkp@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	linux-samsung-soc@vger.kernel.org,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Subject: Re: [PATCH v12 12/14] dt-bindings: ufs: Add NXP S32N79 UFS host
 controller
Message-ID: <179639531781.3204317.13424141813347096987.robh@kernel.org>
References: <20261204-b4-ufs-s32n7-v12-0-4cf32fc871a0@oss.nxp.com>
 <20261204-b4-ufs-s32n7-v12-12-4cf32fc871a0@oss.nxp.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204-b4-ufs-s32n7-v12-12-4cf32fc871a0@oss.nxp.com>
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Fri, 04 Dec 2026 09:35:21 +0100, Larisa Grigore wrote:
> Document the UFS host controller on the NXP S32N79 SoC.
> 
> The controller has a single functional clock, "core", whose rate is set
> by the clock provider and is not scaled.
> 
> Reviewed-by: Frank Li <Frank.Li@nxp.com>
> Signed-off-by: Larisa Grigore <larisa.grigore@oss.nxp.com>
> ---
>  .../devicetree/bindings/ufs/nxp,s32n79-ufshc.yaml  | 55 ++++++++++++++++++++++
>  1 file changed, 55 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


