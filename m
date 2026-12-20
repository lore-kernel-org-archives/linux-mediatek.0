Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55DA0606A681
	for <linux-mediatek@archiver.kernel.org>; Sun, 20 Dec 2026 15:15:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U2empQW/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZT9KJV6K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qegNbnDr9WH2wL8KMu1EeBrf++Of36mqsIJLdPXa9ww=; b=U2empQW/sH3CX3
	jK3gcA7T+e4x/ixxkddYs2wgZLHsmDX/46Mm2a6WWIqP6+NO09AdiJUmkS8WK0a9rC6UVcQh+ZU9G
	lucmpUACK3wA24Pf/eMmGspPmWb1qx+gK3r8A8ShEcKp3baKLZjrIjIiUdfSGqFMUPpLBt7/jSPm3
	EOmoSjwyjEGFWT7GXLi5KAwNR0dI/UQWGBla8x+rzvOykEkWjdkxNQnuvy38kblw3H+WOD0CMj1Fq
	Hecwag9THlxeVq7t3UfIiOSgW3D5R+WePSV835JSpL+EQBA/Z2joDEPiZwqigvcvcLSZKv80f8AMV
	PvJS0ZfZqNrfmNYKdNbg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIdO-00000006Qfr-3aIc;
	Sun, 20 Dec 2026 15:15:38 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIdN-00000006QfX-34g5;
	Sun, 20 Dec 2026 15:15:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1FA2D41F3B;
	Sun, 20 Dec 2026 15:15:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 273321F000D9;
	Sun, 20 Dec 2026 15:15:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797779737;
	bh=qegNbnDr9WH2wL8KMu1EeBrf++Of36mqsIJLdPXa9ww=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ZT9KJV6K4Ml6dipStTlHydkBkaoHjVAL/N8D7Paa7+o/L4lqLeIpiDFx/RO0CN7WL
	 jWJxzMHCZDrmAbXZeTzFeC6HMX2RgtHjrcbnjQ/aWYT3wB1drgrFTDu3ITxR7khHTB
	 ToRlGndjAj8xrk8JQN9ySqN06yza3hnMOC3REMj7f/c6Xc8Oah5HzH8uHrieNGAXZj
	 t4vTDw+Dy+X2EjGsYSHsuHS3H3UqUTjbRtxr5/MHdkXLuyQZspcbKFt60zmp9IokkB
	 fQHBA7WyIAr753dQzT+4iQhRpCuTm5CFhI8C7tLxO6L0WL5u29zEt65HFd78d7U/ZW
	 5lVWkjUCv8vNw==
Date: Sun, 20 Dec 2026 15:15:25 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org>
Cc: rva333@protonmail.com, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Matthias Brugger
 <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
 <angelogioacchino.delregno@collabora.com>, Zhiyong Tao
 <zhiyong.tao@mediatek.com>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Subject: Re: [PATCH 3/4] iio: adc: mt6577_auxadc: convert driver to modern
 APIs
Message-ID: <20261220151525.30f92d68@jic23-hlaptop>
In-Reply-To: <20261219-6768-adc-v1-3-6f05e5eb6d37@protonmail.com>
References: <20261219-6768-adc-v1-0-6f05e5eb6d37@protonmail.com>
	<20261219-6768-adc-v1-3-6f05e5eb6d37@protonmail.com>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 19 Dec 2026 17:04:59 +0200
Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org> wrote:

> From: Roman Vivchar <rva333@protonmail.com>
> 
> This driver already partially uses devm_* APIs, except the mutex, which
> is initialized with mutex_init() and never destroyed. Replace it with
> devm_mutex_init for additional debugging features. Also replace manual
> locking with guard() macro to get rid of goto and return error in-place.
> Finally, replace &pdev->dev boilerplate with local 'dev' variable.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>

There seem to be several different types of change in here.
Generally for that we would break them up into individual patches with
one per type of change.

Here that would be one for the guard() usage + refactoring that enables
and one for the local variable dev.  Fine to role the devm_mutex_init()
into that second one to reduce churn.

Other than that, looks good to me.

Jonathan




