Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4F37606A327
	for <linux-mediatek@archiver.kernel.org>; Mon, 14 Dec 2026 09:30:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DdBNeuTo;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cPQ5dyNj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bGOVNol4IVjCr3pYxyTvdTriXJlsKN8lTqsT7s4878A=; b=DdBNeuTomM3gKnzzMIcnLUbe/I
	OPQURUjHW3fEErCTBZOUMqr8LGN2SJ30c1iQ7eFsj80SQiKB6gpUhYYNf/ZH9qQPx2pOdKqHI7vqj
	JDj52GOUuNTWCtIKq/xMRR81eSFXO7Tar+pejNavwfqKA0RxFGv58zf8UanRhvZmNMNavirn4wSvL
	uwHEVBSBxNSm/P3C189y3pztFY8GzPpbrUDf9vdx4ELNM3p4ObhTe5GH3jrwVC5CmbVI6hVFHjmrE
	TfsngHIoBM8eoWRuIWDKcD+/eFZq98FZJywSMNmfFhyN1MT+60mKp72uqtZ8FZdeeuudusp3ulYkY
	DyfNNADA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2Nw-00000006vET-0GAa;
	Mon, 14 Dec 2026 09:30:21 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2Nt-00000006vDh-3kTg;
	Mon, 14 Dec 2026 09:30:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 297F461F3E;
	Mon, 14 Dec 2026 09:30:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1315E1F00936;
	Mon, 14 Dec 2026 09:30:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797240616;
	bh=bGOVNol4IVjCr3pYxyTvdTriXJlsKN8lTqsT7s4878A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cPQ5dyNjOyvQda49SCSXHqR65l/k8KcettsThf6GYsdwtGjH6zFwuh91W7vMz1psm
	 fzROXoHV2g0FVsuiNkipyLg+dqmQuesZ+6o/De38RK/wC9bKYbXaZeJ6t74KLL4dg0
	 fTnayx1c3Vw3HCP0bnpEebpJhhxvnRc4ZQ/KLHMUnVsyLoHaLt/7JenZPdwFRtYYuE
	 Qxr/eM0jTwpSv/7qesLSVA0nuz5KiiyPLJNBJ63Pes5VTDbgrvxt0vJ/j5pu4eb3gp
	 1BTGJcqQFLqk6xb597nlEIm9iq4ieAJXhhnbAAtx/f4Y9F5A5dClSCjsItjhkfs/Rn
	 n1gPhRAAtF4bw==
Date: Mon, 14 Dec 2026 10:30:13 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Jiaxin Yu <jiaxin.yu@mediatek.com>, 
	Shane Chien <shane.chien@mediatek.com>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH 01/11] dt-bindings: sound: mt8192-afe-pcm: Add MT6983
Message-ID: <20261214-slick-hidden-sambar-afdde0@quoll>
References: <20261213-aries-audio-v1-0-686258d9d0d8@yahoo.com>
 <20261213-aries-audio-v1-1-686258d9d0d8@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261213-aries-audio-v1-1-686258d9d0d8@yahoo.com>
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 02:04:45PM +0530, Venkat Yadlapati wrote:
> +            - description: APLL1 and APLL2 divider for I2S port 9
> +            - description: Top mux for audio subsystem
> +            - description: 26MHz clock for audio subsystem
> +
> +        clock-names:
> +          items:
> +            - const: aud_afe_clk
> +            - const: aud_dac_clk
> +            - const: aud_dac_predis_clk
> +            - const: aud_adc_clk
> +            - const: aud_adda6_adc_clk
> +            - const: aud_apll22m_clk
> +            - const: aud_apll24m_clk
> +            - const: aud_apll1_tuner_clk
> +            - const: aud_apll2_tuner_clk
> +            - const: aud_tdm_clk
> +            - const: aud_tml_clk
> +            - const: aud_nle
> +            - const: aud_dac_hires_clk
> +            - const: aud_adc_hires_clk
> +            - const: aud_adc_hires_tml
> +            - const: aud_adda6_adc_hires_clk
> +            - const: aud_3rd_dac_clk
> +            - const: aud_3rd_dac_predis_clk
> +            - const: aud_3rd_dac_tml
> +            - const: aud_3rd_dac_hires_clk
> +            - const: aud_infra_clk

New clocks are going to the end and then the list is the same as old
one, no?

> +            - const: aud_infra_26m_clk
> +            - const: top_mux_audio
> +            - const: top_mux_audio_int
> +            - const: top_mainpll_d4_d4

Best regards,
Krzysztof


