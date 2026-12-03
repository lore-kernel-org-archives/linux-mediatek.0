Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51AB8606A32C
	for <linux-mediatek@archiver.kernel.org>; Thu,  3 Dec 2026 08:42:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P7kNaMN4;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dIYPNmxc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=H80eyxRUWeDTeVUZgKtyyC7ZdTSuZHvkkoeO95mx6aI=; b=P7kNaMN4MP6F3EgRRNh7C1U4LE
	Qj0TY8qvw+DCRYPs8Bfk3CLkW7UWZl6FFaCLtBnGgECEOVs+8RVtUWZNI061jzJacSa3kRbK4GTGw
	Ei2fT1SnuxXyUuF20yvX95I86BROhq9tw6hyc4N4AZ4E7TuK9AiHPZv/HtCNegsdnELRxwkGUrG8x
	0FC3rusJeR5mV3iAKkm7qrz9ogq717ZK4XHGFGG5jn5ApDYjSMURmIRZ49TFm/8ifTJwSXDbU+P7m
	plZevqYE2tiChagqpxt2J8rttsKdsOHl+WFPNZOr/uUxqX+7lSkE4uRumPreY16kahI2sL+1UJrzO
	W/5xEv7g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ2Or-0000000DtUZ-08J2;
	Thu, 03 Dec 2026 08:42:45 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ2Oq-0000000DtU3-18hp
	for linux-mediatek@lists.infradead.org;
	Thu, 03 Dec 2026 08:42:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id B75DE62447;
	Thu,  3 Dec 2026 08:42:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id E31261F00896;
	Thu,  3 Dec 2026 08:42:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796287363;
	bh=H80eyxRUWeDTeVUZgKtyyC7ZdTSuZHvkkoeO95mx6aI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dIYPNmxcC3gxBaqoqVWmfp2jGbZTTMB0yRppC3SHjdJIRN37E1SlHBT8b4z2JBMHg
	 +8rEs/8zKkat8T2lC48A8h+e+yGMCPHKYXNd8Het/dc3ncZLnJeODfgJtFcS+hIt5v
	 eO+o8A6qlHZf5mrhl0yZxppjuoqO4h25YRB2x3okuVGWR991vNN0MJaRTtCzh5gEm8
	 sXypmhz/krLzg4bRU0ewGqfWMqXVFt1x6buLiTQ/1BzDh2tiBwRacJ/AHSXPP4zsIx
	 A4rkiHX7kIqskglRsgqjNY6ew2Z3lFm5GD6RtWkusRDZPtvzJNi/fsnuM4HMFRvt7j
	 RKelUuj3qx+Rw==
Date: Thu, 3 Dec 2026 09:42:40 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
To: John Crispin <john@phrozen.org>
Cc: Lorenzo Bianconi <lorenzo@kernel.org>, Lee Jones <lee@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Christian Marangi <ansuelsmth@gmail.com>, 
	devicetree@vger.kernel.org, lei.dong@airoha.com, Linqi.zhang@airoha.com, 
	linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org, linux-pwm@vger.kernel.org, 
	mfd@lists.linux.dev, Rajeev.kumar@airoha.com, upstream@airoha.com, 
	Weifeng.xu@airoha.com, zhengping.zhang@airoha.com
Subject: Re: [PATCH 2/3] mfd: add Airoha GPIO system controller driver
Message-ID: <axErH3IMK3iNrQt9@monoceros>
References: <20261201194434.3132187-1-john@phrozen.org>
 <20261201194434.3132187-3-john@phrozen.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="k425x4kfgfweoac2"
Content-Disposition: inline
In-Reply-To: <20261201194434.3132187-3-john@phrozen.org>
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--k425x4kfgfweoac2
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 2/3] mfd: add Airoha GPIO system controller driver
MIME-Version: 1.0

Hello,

On Tue, Dec 01, 2026 at 08:44:33PM +0100, John Crispin wrote:
> +#include <linux/array_size.h>
> +#include <linux/mfd/core.h>
> +#include <linux/mod_devicetable.h>
> +#include <linux/module.h>
> +#include <linux/platform_device.h>

Please don't include <linux/mod_devicetable.h>. I work on removing that
header and <linux/platform_device.h> already gives you of_devcie_id, so
you can just drop it without the need for a replacement.

Best regards
Uwe

--k425x4kfgfweoac2
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsRK30ACgkQj4D7WH0S
/k4XLwgAtyrAnkbnnc00BrJvoHIFvuW14IASwxlIBM47VN7La269KlGVtd9/lBCQ
pc4EmoSxVEcD24xmfyZ57AEKsa7RpG1yq+ZNOt9oEkg3J3fjShOBnWBlZbzW2TGz
4BGlTHcIqzlscK9rFppMnxlRnZHU5K8OH+Wq7zuc7j2ajxS3/ewry/e/1+qtepP+
xwS+fHT6asIqsyRD+HEJ9Hl4/OK/GA0bzPkq3tINbLJBh19jStfp2i9rxQRc9Cpb
KOWNHRPK1gvq1GKc5zbqkY5cKHOQ9vHIsDh9cCOqeXkliI2b7LrLaVJ//pJGUFHp
pBt2hFoRLxHRZx51DzZfM/5vv3MdBA==
=GI+1
-----END PGP SIGNATURE-----

--k425x4kfgfweoac2--

