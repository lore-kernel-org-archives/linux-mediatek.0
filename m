Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A72BB606A684
	for <linux-mediatek@archiver.kernel.org>; Sat,  2 Jan 2027 10:01:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FxUx22pE;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bz1kjE+v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eP01fEvQrE0cWtel21JcM/MdJRyYWnLO/IMWYZlU2kU=; b=FxUx22pE6PJ+7FHFq4PD53dXie
	w0j5uBKdi1acmVCmoOowplJ7/vKpc1G1gFnoyv8x/IsMMvSE2tankJ6gMJsh1b24nYb7Q8m9UoO+K
	gEpyAwADm3+EMTUHMUHfiTDPOAqvxnYYRs9D2gFApgo6pUtUPnz52ors2ySzvuYBQ/3l/YKGlmCuG
	wiN0MsEId4O/JCtnPOpd/rpxr/P5izGPRvMrPoaVbWccCurOSZHe2UBvd+jc071m31KJ4MQEdpH89
	NE9xFwobU+UI75Ev1CXpjTsLINOthjg8Sfxldk3VxzKcd6aHed7sD88Ke1jSBxuN4z2b2/MglzdwQ
	GbiOH2mQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjvv8-00000002KDY-30oY;
	Sat, 02 Jan 2027 10:01:06 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjvv4-00000002KCK-0gJ9;
	Sat, 02 Jan 2027 10:01:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E435942295;
	Sat,  2 Jan 2027 10:01:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B56A81F000D1;
	Sat,  2 Jan 2027 10:01:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798884061;
	bh=eP01fEvQrE0cWtel21JcM/MdJRyYWnLO/IMWYZlU2kU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Bz1kjE+vXfGoxBTjNkQE+vX7Va73C1gte0Rj8Lu2IhxzeFeSCOOfFC0jY7X2zNMRU
	 l2qSwVSgpx19gQwuM/jce5xB+Rzy2MrgLAw1GTHGA1cLoDzMA/3njX36q4rR3l77K0
	 4BBOD8bq467fC4kQACOEj9Q9Xvkvs17DDMKAH10dxGLzvF1sIMn1/G9zD7fPoL+CZ/
	 BC8Km0sJno0omvJflqSDYnj7b3hZiP3sKRzOzuDNLAGdE5WXT1nmX7woPi2avRgbtJ
	 pVeDpRTwT9bkkuoYU06mwmhR/knKwRv6KfFXRj5/bCx8eXJmFwPP6kVO5wx4twa7Fc
	 fXTcoj37+g4Rw==
Date: Sat, 2 Jan 2027 11:00:57 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Erik Inkinen <erik.inkinen@erikinkinen.fi>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>, devicetree@vger.kernel.org, 
	linux-watchdog@vger.kernel.org, Matthias Brugger <matthias.bgg@gmail.com>, 
	Rob Herring <robh@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org, 
	Conor Dooley <conor+dt@kernel.org>, Guenter Roeck <linux@roeck-us.net>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH 07/10] dt-bindings: watchdog: mediatek: Add MT6763
 watchdog
Message-ID: <20270102-quiet-pompous-toucanet-e16d19@quoll>
References: <20261231-mt6763-initial-v1-0-5511d03af302@erikinkinen.fi>
 <20261231-mt6763-initial-v1-7-5511d03af302@erikinkinen.fi>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261231-mt6763-initial-v1-7-5511d03af302@erikinkinen.fi>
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
X-Spam-Status: No, score=-22.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Fri, 01 Jan 2027 01:45:59 +0200, Erik Inkinen wrote:
> The MT6763 and MT6768 watchdogs share the same register layout.
> All twelve subsystem reset IDs select the same non-contiguous bits
> in SWSYSRST, and neither watchdog needs a write to SWSYSRST_EN.
> 
> Use the MT6768 fallback so the existing driver can also provide the
> subsystem resets on MT6763.
> 
> Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
> ---
> 
> The MT6768 fallback selects mt6768_data because MT6763 and MT6768 have
> identical subsystem reset IDs and SWSYSRST bit assignments. The vendor
> kernels also use the same registers, request bit and write keys for
> direct thermal reset [1, 2]. This suggests we can continue to share
> mt6768_data when we add support for direct thermal reset.
> 
> [1] https://github.com/HelloVolla/android_kernel_volla_mt6763/blob/e14904901fe526651e09c85acee63401bc445024/drivers/watchdog/mediatek/wdt/common/wdt_v2/mtk_wdt.h#L114-L129
> [2] https://github.com/HelloVolla/android_kernel_volla_mt6768/blob/a6c8f07203f4878410226437f7e476a5a16d8c27/drivers/watchdog/mediatek/wdt/common/wdt_v2/mtk_wdt.h#L145-L161
> 
>  .../devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml         | 3 +++
> [...]

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





