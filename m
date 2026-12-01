Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02E3F606A333
	for <linux-mediatek@archiver.kernel.org>; Tue,  1 Dec 2026 17:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VEL9VKet;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gc6LksPv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SwRrURFbg6ShOGuw/11ApmzpFBCtRJ4gFf7ZhQlm/sU=; b=VEL9VKet07Zk2o
	LuFbImMSomx7jGIKw+qxJMh+NZTksTE7T/hJLRhbyQLL4q8OWe0EAGw0DMjewyiTVT0feaOcWTxe6
	YMY0zq/cQsh7qLr0kyMGQPOVzC1t3c45um2OgAnJmDDqJIe0KwX7RUS2d/h1k9EnLas21fiGwh4Z+
	vr55NEzPkthps3kyZmMfSty4HM52ehC426ERQfRhhYC7ZoVh7rCCSORRIkALU/bTL3qQwKH7cOjMf
	CUkbm+TvL7nJI0j67T0HxXwXkQ3poEIVXjoi9pqOiIk/SzU0l1Qjq4S5Fy0TMHCqAF7D7s95jQJvq
	iD8CXMjsLpmwXqDTHoag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRZ5-00000008uPU-2r8E;
	Tue, 01 Dec 2026 17:22:51 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRZ4-00000008uOh-2ieL;
	Tue, 01 Dec 2026 17:22:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6822544361;
	Tue,  1 Dec 2026 17:22:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF23C1F000C1;
	Tue,  1 Dec 2026 17:22:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796145770;
	bh=SwRrURFbg6ShOGuw/11ApmzpFBCtRJ4gFf7ZhQlm/sU=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=gc6LksPvbU44cg2Gpto4VSqwGhD7bVMIJTDOExfXloaNGTh89hhRTUAAUMrYNx+Yh
	 SyfWkMj0lWG5jNTHikLexWZzwJYRAyXgFUM5g3604DC6gNwGMBX89mr316O1lLoGKG
	 4Yfn4TSeMX2tNasrWUkx0MvjpYJ0f7eSWGlIVjkhSQ6jckDP/cE7kcjc7Dk0jub2Pz
	 bLyPHllSFjiIIW1eA0yV+hMvmZtYbFHSuRjeKeLT49e8DA8EB1oNENdSNrdkeQtwh7
	 T2J5qF+bR9GMggfURDnrvQrqciPJVH+7U+XW8RtCPvJRnqS4z9VSdejXO/0uD14gVX
	 gzFNw4bQIHd7w==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/2] dt-bindings: pinctrl: mediatek: Add MT8163
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Ben Grisdale <bengris32@protonmail.ch>
Cc: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sean Wang <sean.wang@kernel.org>, linux-gpio@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
In-Reply-To: <20261117-mt8163-pinctrl-v1-1-2cfd12206b17@protonmail.ch>
References: <20261117-mt8163-pinctrl-v1-0-2cfd12206b17@protonmail.ch>
 <20261117-mt8163-pinctrl-v1-1-2cfd12206b17@protonmail.ch>
Date: Tue, 01 Dec 2026 11:22:41 -0600
Message-Id: <179614576191.1559807.14546482375333656753.b4-review@b4>
X-Mailer: b4 0.17-dev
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
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 17 Nov 2026 21:00:41 +0000, Ben Grisdale <bengris32@protonmail.ch> wrote:
> Add device tree bindings for the pin controller on the MediaTek
> MT8163 SoC, along with a header defining the pinmux values.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

-- 
Rob Herring (Arm) <robh@kernel.org>

