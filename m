Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23664606A692
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 17:39:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rkhBpzEt;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D31t+JNA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=w5tM+qJ6GptI1jXQFr0e8t2CeHg78jXEb8EQ09p8cbk=; b=rkhBpzEt6TUy/1q83M0hPY7GaC
	NIYRjtsWwDJ0yh8OYcYXuUpPPYV73g7S0x2x75fBXcUaR/f/HbNMYnCebklb3LJHL13HzVGkaWEuQ
	z5TDESGHrMbtMl8fAKWDQN+pzDx7zqMw+9SPadgFlUK694OcUUmih2v3LqGLGtOf4KKecZXUXmlO/
	59GcaFttnSOve66hGk0bu0xT7sbUA2GHS8lx2sXFKT6ajxoFZ1BODSeIUo+4dYX9WQiQteFjvJUgl
	npTWuA6M4GRFOzt74+3LcWpfX70sIwUbXUKYSobawUUXSSrAFDm/FJ8/QmEFWUNeDsaCtmdSvWgXb
	p93eOldw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacgg-00000006iTR-3gJE;
	Mon, 07 Dec 2026 17:39:42 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacgf-00000006iT5-15qx;
	Mon, 07 Dec 2026 17:39:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9BA5B4128E;
	Mon,  7 Dec 2026 17:39:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E1351F00A04;
	Mon,  7 Dec 2026 17:39:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796665180;
	bh=w5tM+qJ6GptI1jXQFr0e8t2CeHg78jXEb8EQ09p8cbk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=D31t+JNAdl0bHCVUs8XouWvyyNMfHS1YHz0XkV9ED3h+JGq4oihY9jkXigYO5UJWo
	 f932ZOmw7c/htHLhp2OciUtCPyq0/2T+MsXiefR1uqIgyPufCzIx++65x1wZ1v9ZCr
	 idhGtaBnlOz4YFGeRuuZiWbkOY/m1SH7YoK78SnMdRRV/D8RTRMITPPYVYRESzVKot
	 0hffNmq6ZGDNMl/hYsYLaWbof96izW3VdV6HFdoHimlZ7oNsbRfPDr/9HiLP3oUPAo
	 1OdmVLO6zF1VPKdaIIt4jZXFydp5MtLd/jb96mTvgmL/cWf3XlIEtI8I9TZtNNk+Nv
	 1J36/qrQoyY7w==
Date: Mon, 7 Dec 2026 11:39:38 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Roman Vivchar <rva333@protonmail.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>,
	linux-watchdog@vger.kernel.org, linux-kernel@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	linux-serial@vger.kernel.org, Sean Wang <sean.wang@mediatek.com>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	Guenter Roeck <linux@roeck-us.net>,
	Jiri Slaby <jirislaby@kernel.org>, Radu Rendec <radu@rendec.net>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	linux-mediatek@lists.infradead.org,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 2/8] dt-bindings: serial: mediatek,uart: add mt6768
Message-ID: <179666517826.1400283.16965853558826846743.robh@kernel.org>
References: <20261126-6768-init-v1-0-abc364a2447e@protonmail.com>
 <20261126-6768-init-v1-2-abc364a2447e@protonmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261126-6768-init-v1-2-abc364a2447e@protonmail.com>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 26 Nov 2026 14:39:55 +0200, Roman Vivchar wrote:
> Add a compatible string for the mt6768 UART that is compatible with the
> mt6577.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>
> ---
>  Documentation/devicetree/bindings/serial/mediatek,uart.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>


