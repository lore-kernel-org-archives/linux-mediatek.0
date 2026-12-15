Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41611606A31F
	for <linux-mediatek@archiver.kernel.org>; Tue, 15 Dec 2026 05:05:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=O+mHfMgL;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fRpvzH5g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=M6u1o88fl20OZYlD8iE0R2Nk9ArBkXF/OJ9AtWVomtg=; b=O+mHfMgLO2JqeXRTa+XcFvrpUB
	uomSsEm9+31IO3Qe8WVF19L7ZEY2OpvivYnGhBHcm9hSlmAKkO5vpDT9EcCUbLZThXjAV++sZ0NcF
	dinrw81YRkrZtiE8ZAtyH8SgpZSSeH3pC3/+6DeuYYnyXJU9YZHHdm17rytk+v9/9BCHeLL+Z/ciY
	8x7qn/lCLC9SE8d7ysrrTC4PQK3M24xjtCc6CGRU96khm7XuhokHUHfuR4mabRnuJabvIKhHuBfu3
	GbQJfA0qE507ZE+3NqTvgJunSw/ejjArXjvfh1P8Q/yzBgHsDYa1Es2WL6qPeUMrP9sl87EAnlRhx
	ehZrfo5w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdKjZ-00000009ciQ-0Sll;
	Tue, 15 Dec 2026 05:05:53 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdKjY-00000009chc-0e9B;
	Tue, 15 Dec 2026 05:05:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8BFF140B0B;
	Tue, 15 Dec 2026 05:05:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DC561F01564;
	Tue, 15 Dec 2026 05:05:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797311151;
	bh=M6u1o88fl20OZYlD8iE0R2Nk9ArBkXF/OJ9AtWVomtg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fRpvzH5gHr+rvgASutvXceVCl/uYeeK2nA40YWep/tL8OXT8VLL1q6hTcqVjaAIgF
	 a+Bbnlg75/XDoZyDAKRn3sk8Zk38GsHCeBHvxcYxFyupuIqSSFe5A3KVMS2gDiKTaJ
	 y6oDC75mJ/qAeYmzKwv1ISjcfC89XDHd1EeE2VJcsMBrH+aU4RKxbTOeHlWeE1GKmK
	 sI2X5MsTE8K38UieveISnu9Sgu+qmMqZN7PwIR8/RNmQzBf1Q5qB1ssr55oSybNGbT
	 9nO+H+4hu/37cPC5C/TA7Y/sluU05dRDqkJQ+CLmHQzVMknxL5RMkzzh1V5o+SMUNL
	 Neqzdfx3md+gg==
Date: Tue, 15 Dec 2026 06:05:47 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
Cc: Conor Dooley <conor.dooley@microchip.com>, 
	Rob Herring <robh@kernel.org>, Mathias Nyman <mathias.nyman@intel.com>, 
	devicetree@vger.kernel.org, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Chunfeng Yun <chunfeng.yun@mediatek.com>, kernel@collabora.com, Matthias Brugger <matthias.bgg@gmail.com>, 
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, linux-arm-kernel@lists.infradead.org, 
	Conor Dooley <conor+dt@kernel.org>, linux-usb@vger.kernel.org, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: Re: [PATCH v3 2/4] dt-bindings: usb: mtu3: add support for MT8189 SoC
Message-ID: <20261215-hulking-dainty-kakapo-fbcad8@quoll>
References: <20261210-mt8189-add-usb-support-v3-0-c013073fe561@collabora.com>
 <20261210-mt8189-add-usb-support-v3-2-c013073fe561@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261210-mt8189-add-usb-support-v3-2-c013073fe561@collabora.com>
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
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 10 Dec 2026 11:03:50 +0100, Louis-Alexis Eyraud wrote:
> Of the five USB controllers present on the MediaTek MT8189 SoC, only
> one (0) is behind the Mediatek USB3 DRD Controller (MTU3).
> 
> Add compatible and wakeup control for it on MT8189 SoC.
> 
> Signed-off-by: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
> ---
>  Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





