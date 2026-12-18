Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B90A8606A33D
	for <linux-mediatek@archiver.kernel.org>; Fri, 18 Dec 2026 08:44:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Rd2DmuxF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kSHEAnZs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HO83rjysna2V8d+5FyO2rNiwwWxnZeBfB7/kSf99kD8=; b=Rd2DmuxFV6qQznauxX/KNUv6kl
	7PdeIfndQV8c6WjA7lwECxFy+JmX8z6xrcNqvFlaxR9SyCw3+DnyecMBXnjXWs7JpRK216nc68n60
	Br4Mig9jA36SjXmWDbwkOYCSG1qmWzbsa7hVdIjkpeVnHd20dHHCLESjkiRuHT85bf+lnvQva5mqq
	HBZTi/jlalUqLC++SHpxieemNGbi9vplDNh3Dw7DGEkRpxDLvUZntYMXhbC07GzWts7seCaxQq742
	wdvdkwFskW93lvnK15EMwOb2S+hZDK0FBDhNpZgrL0I01QxbivWFnbukRmPbqMwxgtmt9pY2BEJtX
	ZJzsB33g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTZR-00000001exk-1gUe;
	Fri, 18 Dec 2026 08:44:09 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTZF-00000001enI-0QNA;
	Fri, 18 Dec 2026 08:43:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2F58D605D2;
	Fri, 18 Dec 2026 08:43:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 347F41F000DA;
	Fri, 18 Dec 2026 08:43:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797583435;
	bh=HO83rjysna2V8d+5FyO2rNiwwWxnZeBfB7/kSf99kD8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kSHEAnZsIZov/783VCOSYYfOauxFx74dwd5U5k/0YqGJXiPduLuM0h0L/qgakGSpk
	 5A9SB7AIP8lJcfg8kLdWYrx4vevWc8ArU24vHVU67Jz4ZRO3TsT/kp3b8vOVf5Jtfy
	 0wInoT8Wm5G6P1KRzOCk0r2V2CRYS7K5+U5i9Y/xc9lBk9S0zzlr3oUE3yW9T4g+rp
	 WkbByAkR4yBVjf4wRcGmh6JK4S1K1isyenR0rszwwVFs/neaEg2kJ7NmqHcGZZbZyE
	 yUwZeps27zNI5no3Wgv1ggPAozqgnKA1zP8Q4KTsF60DaRppwLrSJpoum+1xH5yvX3
	 aLqJE2dejGIrA==
Date: Fri, 18 Dec 2026 09:43:53 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Alexander Letuchiy <asalde.le1@gmail.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, linux-mediatek@lists.infradead.org, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, phone-devel@vger.kernel.org, devicetree@vger.kernel.org, 
	Conor Dooley <conor+dt@kernel.org>, linux-kernel@vger.kernel.org, Sean Wang <sean.wang@kernel.org>, 
	linux-gpio@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Linus Walleij <linusw@kernel.org>
Subject: Re: [PATCH v2 1/3] dt-bindings: pinctrl: mediatek,mt6895-pinctrl:
 Add MT6983
Message-ID: <20261218-accelerated-tasteful-boobook-f5191f@quoll>
References: <20261213-aries-pinctrl-v2-0-73445c27e3f6@yahoo.com>
 <20261213-aries-pinctrl-v2-1-73445c27e3f6@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261213-aries-pinctrl-v2-1-73445c27e3f6@yahoo.com>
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sun, 13 Dec 2026 22:20:39 +0530, Venkat Yadlapati wrote:
> The MT6983 (Dimensity 9000) pin controller has the same register layout
> as the MT6895 one: the same thirteen IO configuration groups and five
> EINT blocks, with the same names, and the same pin configuration
> properties.
> 
> Add its compatible to the MT6895 binding. The MT6983 has fewer GPIOs,
> 234 plus 11 virtual EINT pins, so limit its gpio-line-names to 245.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
>  .../bindings/pinctrl/mediatek,mt6895-pinctrl.yaml   | 21 +++++++++++++++++----
>  1 file changed, 17 insertions(+), 4 deletions(-)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





