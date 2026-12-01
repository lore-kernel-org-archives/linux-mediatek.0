Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83556606A32A
	for <linux-mediatek@archiver.kernel.org>; Tue,  1 Dec 2026 02:49:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B8uHlxHl;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i1D++0La
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1MGzofE/0ysCvk7/A9KGKE4AQyPvBz7IhbDVo8EfXpw=; b=B8uHlxHl3fBqg8lI3XT/WSF4xF
	pZmfqYYFxKQd/8TrfAnKE8KXLDsbnhcIRwpO6O5drf4gYgdbkOu93l/BSwCdgN2S8gNMJvDeryPBr
	ARQCikXWzOc57JxrWOSF5Vj/VA5iOy/OyovhmtoORqrbeNws88ofkfLxXZPAGKtghDzeVh9Jd7CX1
	9Yo1BgXu4uE3QA4CMIaWsvOvLDWBGoVVIgyN6bAEm7hx+cgkMSzB0PEtMYS9Ul5y8yiObCFRVHwo7
	pO3abIG/WcWoGZn0Jwreb7cjW46UMOiHPyyJVLXuCxZzlqTzPVFpsxvq921+RbwCFKWNh5svMoCNP
	8D9LLKhQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDvl-00000006MSr-3t5z;
	Tue, 01 Dec 2026 02:49:21 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDvk-00000006MSS-0oIt;
	Tue, 01 Dec 2026 02:49:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6D46A61244;
	Tue,  1 Dec 2026 02:49:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9C1F1F000C1;
	Tue,  1 Dec 2026 02:49:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796093359;
	bh=1MGzofE/0ysCvk7/A9KGKE4AQyPvBz7IhbDVo8EfXpw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=i1D++0LaSux74797XQu9cFWBvf63TSJokOWdX9yzimMVbmFJ8D6sncUdA+XCN54Ag
	 ldsGOK0+Bsrk3LCTqq9eiHY5glPh+ZwvgoT6TsxJr4q2HqVYjYHbTD6gfzzT71V2a2
	 z9qCLMrPVF6PHildtGqmsGt/LUMNguHfAmV7WwwEegehmHin3m+DHX8jfSKndcC1+k
	 Bo1LUyQ0EMnS7akIAge+78hlJhM/nJ2/VY05pLrUx17iC68zvqILGQ4KXH8hWwKJRP
	 YMx65QLQsmu4reTBowCiqcBe1/Wnx5LvS0mTOa/fZcwo58UH/RblKQxtYhIkE9o3+K
	 B2j7WM3gkjL1g==
Date: Mon, 30 Nov 2026 20:49:16 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Ben Grisdale <bengris32@protonmail.ch>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Alexandre Mergnat <amergnat@baylibre.com>,
	linux-mediatek@lists.infradead.org,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Flora Fu <flora.fu@mediatek.com>, devicetree@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: soc: mediatek: pwrap: Add MT8163
Message-ID: <179609335612.4008337.16758014854920159111.robh@kernel.org>
References: <20261117-mt8163-pwrap-support-v1-0-b00fa10035a5@protonmail.ch>
 <20261117-mt8163-pwrap-support-v1-1-b00fa10035a5@protonmail.ch>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261117-mt8163-pwrap-support-v1-1-b00fa10035a5@protonmail.ch>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, 17 Nov 2026 13:28:08 +0000, Ben Grisdale wrote:
> Add a compatible for the PMIC wrapper found on the MediaTek MT8163 SoC.
> 
> Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
> ---
>  Documentation/devicetree/bindings/soc/mediatek/mediatek,pwrap.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>


