Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55D63606A32D
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 19:00:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uu89TC7s;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OhpYshfQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QjqT6RLqWh9U3Qxioc4sULwTuEv4LCsuXLA2ixRrD+E=; b=uu89TC7sYNB+1pDASpRNhnmsSH
	VuVdGy6au32tE36tUlsYTsg2tSTkvKib5lozNbyQBo3JVnz14QfTh7lX3UDxlF4ec7MjPvmfIXcNS
	ODiDEOEDz+XSJYz3IHVRezVOM3bSEAskI+7NgGDA553gilY0Z1QVY3Iu6NkMFVVvGRVYRIfx8Yf/h
	nJ68CpPgKg1KJtk8aZXb6O/SCA8aUcQeLXCTY6wE0rthzf+i3ByZeez+3skMm9O4TGEEf766+qeL3
	vMbDGq8SflX7G6T9Lqz0srnr5fZUkMfk6bhO2mUGke8YobWwO20kT+XFO3F9GHCY8ZQFR0GgJPPZd
	bAl9wH5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbjNo-0000000GMSl-20JL;
	Thu, 10 Dec 2026 19:00:48 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbjNn-0000000GMSP-0cyK;
	Thu, 10 Dec 2026 19:00:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 77A026110B;
	Thu, 10 Dec 2026 19:00:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6539D1F00936;
	Thu, 10 Dec 2026 19:00:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796929246;
	bh=QjqT6RLqWh9U3Qxioc4sULwTuEv4LCsuXLA2ixRrD+E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OhpYshfQ1qDp/aoAXVfI2nlvQXYb0wHOS6R7OIYdLwpYsuPS7KMADvV6YrQ0DpJX2
	 Xi7JB0YTGwwrgv2SP3tska0Q3QCe+61V/h4U+ahrqV1OPHfzuw6UMv+laN/AgznRAS
	 qsx/rGQZ7wh+3yWhzb7cMN+kKml35C2ibzmZNdaM0T7vipqWEzHLc+QQl5W6tcykc5
	 yJG2S8aVkbJetG0xa4E/ULcE3wG5Ml5sKUT4quFxI278/rqb1G8L7IwRlQPG8RrB30
	 CA34yIuY3Ez5VkjxPufCC6NQImUfBsGS1sEKI8NopAZAAd1rbk4xY5bKj2OrKCVYnY
	 JD2Z3u23Hco/g==
Date: Thu, 10 Dec 2026 19:00:41 +0000
From: Conor Dooley <conor@kernel.org>
To: rva333@protonmail.com
Cc: Yong Wu <yong.wu@mediatek.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	iommu@lists.linux.dev, linux-mediatek@lists.infradead.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 1/2] dt-bindings: iommu: mediatek,iommu: add mt6797
Message-ID: <20261210-sliver-isolated-71a3da04c718@spud>
References: <20261210-6797-iommu-v1-0-773147f5c53d@protonmail.com>
 <20261210-6797-iommu-v1-1-773147f5c53d@protonmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="9r35rmQS/I5OfP1E"
Content-Disposition: inline
In-Reply-To: <20261210-6797-iommu-v1-1-773147f5c53d@protonmail.com>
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--9r35rmQS/I5OfP1E
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--9r35rmQS/I5OfP1E
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxr22QAKCRB4tDGHoIJi
0jSCAP42H3CEhvK/EgCAshUemLkSczjnONKFGQG8rggHJjNwKwEA1eSCsAyjR343
AWtqKFXWQqHNjKeZW7a1gmC+Z4QWfwE=
=goO+
-----END PGP SIGNATURE-----

--9r35rmQS/I5OfP1E--

