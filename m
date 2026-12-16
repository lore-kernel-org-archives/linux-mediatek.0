Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFBA6606A32E
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 20:49:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BCkeNNhN;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZLMOXldo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AAMWF8pDNEUoIf2xXCnkUAVP34Qoml4juUnpETYi+GY=; b=BCkeNNhNFe90RIOOn7iIzxv55H
	ZZT0jUoedDIreXGORAgyWVM4EmLhk+0O2o13a9Z78CaiZmC/PgdZm3MLamaSW9xUlgOv6NPnI0qTn
	H0uaxF7nVhBXSRMJ1KB6hwQlcXyQC3FxI4FWvTxYH/Glmc+j2dsZvo5XW0Cj2J2GO7+QCKjClkrju
	/QYN4xHiNhuRAW6zKUVvdjgCn65lyjCDKXHMga38gtgAGBz71Fjk8b+yQCPbXE+EpemHyePqsMtYj
	FRH9WdAVVW9Dti1SAd346ZzkL3IsfmBNEgZdzH7jGblgPIIXRuYxyZknL7Py8hnsMx4rAbXDA8DoY
	EzAs3e9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdvwj-0000000F8bd-2JNk;
	Wed, 16 Dec 2026 20:49:57 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdvwi-0000000F8bB-31Jx;
	Wed, 16 Dec 2026 20:49:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3146044869;
	Wed, 16 Dec 2026 20:49:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B78F11F00936;
	Wed, 16 Dec 2026 20:49:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454196;
	bh=AAMWF8pDNEUoIf2xXCnkUAVP34Qoml4juUnpETYi+GY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZLMOXldop/CKQg2+v//PGGA+pHoArxb+B2pnt1dKlk40+3mAcjNKwfh88Dz1ByySf
	 IycS89WLWhfAabuEJBr6R+/I4zMPxVHuQiiRVhl1cj9UOx0y2aTuDIre2gPtekEVMP
	 Hc/Cnofen2xX7LE0/McpOaMxylZO3kZn+j/7mJL7CRjwtctq3C8h6r3Cg0U3rG2JO3
	 VhGxqVvSyzbNdnxCHlg7V+118q+asYPMMsctOe2qQY7bAzJmKGlhWKTgXuq1e37qiW
	 s2sSCd8G/7zQ5B54yOYc+NewP4uBD1LfgKZ+ibgEaL6Gm7hvP+N8lXiBY2N4eFchZ1
	 JaBwXYY3qbxag==
Date: Wed, 16 Dec 2026 14:49:54 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Alexander Letuchiy <asalde.le1@gmail.com>
Cc: Jerome Brunet <jbrunet+clk@baylibre.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>, Lee Jones <lee@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-clk@vger.kernel.org,
	mfd@lists.linux.dev, Matthias Brugger <matthias.bgg@gmail.com>,
	devicetree@vger.kernel.org,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-kernel@vger.kernel.org,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-arm-kernel@lists.infradead.org,
	Stephen Boyd <sboyd@kernel.org>, linux-mediatek@lists.infradead.org
Subject: Re: [PATCH 03/19] dt-bindings: mfd: syscon: Add MediaTek MT6895
 hardware voter
Message-ID: <179745419063.362409.264546009774667661.robh@kernel.org>
References: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
 <20261207-clk-mt6895-v1-3-50b3bea13c96@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207-clk-mt6895-v1-3-50b3bea13c96@gmail.com>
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Mon, 07 Dec 2026 19:55:51 +0300, Alexander Letuchiy wrote:
> Document the register block of the MT6895 hardware voter (HWV), which
> the MT6895 clock controllers access through the mediatek,hardware-voter
> property.
> 
> On MT6895 the voter only collects clock votes; the power domains are
> switched directly through SCPSYS, so there is no power controller
> function to describe, unlike on MT8196.
> 
> Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
> ---
>  Documentation/devicetree/bindings/mfd/syscon.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>


