Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89F5E60A3824
	for <linux-mediatek@archiver.kernel.org>; Fri, 18 Dec 2026 08:43:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kTWDWYPd;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XiHyPd0m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vHNnFmIsdiP7jqWJcC16U2xtRp+Z/af6tgM0co7uf/s=; b=kTWDWYPdhRZYDS2biotkTJPeGH
	I9ehtKff6VrFNP6GWkHxcQEqKF66ino53SuwocgD2SF7Cb8RQOFw9hqoIZSm82/EswFVVctCzxYjD
	hPkmOTC/YwHbJ8re29rwZ93Y5fNuXmWaApNOnBp3JY/29cL7LGX5W9aeGbqVTVqLhigndKb9vG5Y9
	tOQgZod8cRATzegx0JN0OzliKyOESHOWiHJckUuQDq+w097EaomCxH2bxc2/1PjWn/ZUPcq/MYKHb
	I74cSsTKCaCiAYQkQBvLLcCseQsDWvK5z8T/Dp+aiATx1bBpK2+o/XjI/38Ac0mZsN138DVOOHyGW
	PINho6qg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTZG-00000001eot-15Dy;
	Fri, 18 Dec 2026 08:43:58 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTZE-00000001enH-2HGt;
	Fri, 18 Dec 2026 08:43:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 063F144330;
	Fri, 18 Dec 2026 08:43:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3639F1F000DB;
	Fri, 18 Dec 2026 08:43:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797583435;
	bh=vHNnFmIsdiP7jqWJcC16U2xtRp+Z/af6tgM0co7uf/s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XiHyPd0mKiPu6MuWNKT+dvZ4t8J7YSsd1TUTxNNbCTSc4OLBWTJxnyeJa+pIrbIns
	 vGG19gJ441TZo/OjUa0PudPDWgUr8iANaQfW+XAZqTFaZCgSmIwWRL06SZw3IJcisI
	 8NcZH+2OjuW39Cma2wO09UdFFeASuMWljmDGQCvsA0rBUYu6sUJf9pcQpiV+exjyEM
	 d4sGjz7HXFQ4vIG/4g70zWS9CAcdy2frfzLNjezxljzhO3GbwmTx67t7/MpZse6jvJ
	 du+NAEyiQxuPlPsQHsxnuNbHKlgrrtRSocfPfxcQt6rE0CaRItmVRSzA/6flXlJDYo
	 kr5HufoeMyooA==
Date: Fri, 18 Dec 2026 09:43:53 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, 
	Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>, Viresh Kumar <viresh.kumar@linaro.org>, 
	Rob Herring <robh@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org, 
	"Rafael J. Wysocki" <rafael@kernel.org>, linux-mediatek@lists.infradead.org, 
	Hector Yuan <hector.yuan@mediatek.com>, linux-pm@vger.kernel.org, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Subject: Re: [PATCH v2] dt-bindings: cpufreq: mediatek-hw: Add MT6983
Message-ID: <20261218-idealistic-bullfrog-from-valhalla-686023@quoll>
References: <20261213-aries-cpufreq-v2-1-f4e95be54491@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261213-aries-cpufreq-v2-1-f4e95be54491@yahoo.com>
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sun, 13 Dec 2026 22:20:37 +0530, Venkat Yadlapati wrote:
> The MT6983 (Dimensity 9000) has three CPU clusters, Cortex-A510,
> Cortex-A710 and Cortex-X2, each with its own frequency domain and its
> own register range in the CPUFREQ hardware.
> 
> Add a compatible for it, with the generic one as fallback, and allow it
> three register ranges. The other SoCs keep at most two.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
> I used an LLM-based coding assistant to help write and split this
> patch. I reviewed every change and tested it on the OnePlus Pad.
> ---
> Changes in v2:
> - Add a mediatek,mt6983-cpufreq-hw compatible with the generic fallback,
>   and allow the third performance domain for it only, instead of for all
>   SoCs (Sashiko, Zhongqiu).
> - Link to v1: https://patch.msgid.link/20261213-aries-cpufreq-v1-1-301f6418863a@yahoo.com
> ---
>  .../bindings/cpufreq/cpufreq-mediatek-hw.yaml      | 23 ++++++++++++++++++++--
>  1 file changed, 21 insertions(+), 2 deletions(-)
> [...]

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





