Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B845B606A334
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 21:10:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NRLKInt0;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K+gY/lud
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=42Qza3uS5Hj87am45gQIO9khP1lAUftFYTLhij8ZzbM=; b=NRLKInt0JBsb/x
	YY3bPbBCRKTwV+R0+DaBoXHe0wTz1HHaV+KSz1ASkpJvqw2GrRjxUE/k+ChcX6UfCElivQ5htuJtP
	cc+aJ45ovaaCR9lnikl+M/e/SfNnqrEkqwxeOHwfb3hRJPKxq6LVX+OQZyP3dSdPdZ0aK2/KpRex8
	+lFwdbQmp9b5X0YEpxND5X//20a1et5AfbjdOOu2trfkA6qR5OPZpyk0P8wb1lFk+fcAlGRD9EZbG
	r/PQCTWyBqbG5yRXkQE7Q8UQ/FE0nY2YhtMHqKi3ZwyLSgm6khANUBwU54HAU6GtpB+2iN/3HtnNu
	O6BMMM6VYzx8oxpMJMHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblOx-0000000GeVE-1JJh;
	Thu, 10 Dec 2026 21:10:07 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblOw-0000000GeUW-0ym7
	for linux-mediatek@lists.infradead.org;
	Thu, 10 Dec 2026 21:10:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D39B84489D
	for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 21:10:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF9ED1F00A12
	for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 21:10:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796937004;
	bh=42Qza3uS5Hj87am45gQIO9khP1lAUftFYTLhij8ZzbM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=K+gY/lud6QaKH20b0JDf2bT/tGKrnnggsuZoPLOm+Lm3sCKah2xG1cc++ahP4lrDv
	 wE1Lfcu1MhCBJz7wOMUBdfRYh+Zkpda7zCld/n2q41blp4tGSfFImqoO+C/Hdc6cpl
	 YEKTRa9ew8TxD93GzROI1XrxBxSJlTfZ98FGzeEfOhZS0XOUkD1awdMgknxINM+0aT
	 gC2kK5pLP2Ym7QgGb0ZW8fCdY5kpIfRvEfXXqafH5w3B1VRy7JZfy2XnRnaNAo57/+
	 EWFCyN9I1pr8MRk1GYO0Y7GhGJZqRrx3rxZdOKYQXwio1DgREz0Kyg8yRtng8czzUA
	 BJJVM7IEopq5g==
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5be4b61fd3dso170832e87.3
        for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 13:10:04 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHLkrTAXKrwYUByrZEty18kK5sV7rAVXst860xtRyNRf9FHSBfRVEejC6zI4JWTvdkBzNEptPJzOk2fSR3G6g==@lists.infradead.org
X-Gm-Message-State: AB4q+uEGR3lzAHuwc8utf/JrwWT/A8DxltTQYpOpzSUaVZy0QeBh7J9Q
	//j7mJDGMYKLeqi/j2Tb051FNlRwRJm0HHDkdH2IGzs+Q/HudvEDSoHaGKIWL1/l2oy1NZJOxOn
	Pr5HeoQHl6gos34k6sIK/QSP7Pva+zig=
X-Received: by 2002:a05:6512:b9a:b0:5bf:b144:fcbd with SMTP id
 2adb3069b0e04-5c505536404mr98691e87.42.1796937003496; Thu, 10 Dec 2026
 13:10:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261124100746.3887616-1-john@phrozen.org>
In-Reply-To: <20261124100746.3887616-1-john@phrozen.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 22:09:48 +0100
X-Gmail-Original-Message-ID: <CAD++jLkRqhVg_QZLuuct9k=kUJJBQv9EA_7FhOBM9GbNdA4pPA@mail.gmail.com>
X-Gm-Features: Aa3M54qw9F0ouK1_T4rPeaES9Hk6mkJpV-1IKvvpFfXZpSGslo7sKRLY7W4y_Sw
Message-ID: <CAD++jLkRqhVg_QZLuuct9k=kUJJBQv9EA_7FhOBM9GbNdA4pPA@mail.gmail.com>
Subject: Re: [PATCH] dt-bindings: pinctrl: airoha: limit the conf pins to the
 largest pin group
To: John Crispin <john@phrozen.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Lorenzo Bianconi <lorenzo@kernel.org>, linux-gpio@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-mediatek@lists.infradead.org, 
	Christian Marangi <ansuelsmth@gmail.com>, lei.dong@airoha.com, Linqi.zhang@airoha.com, 
	Rajeev.kumar@airoha.com, upstream@airoha.com, Weifeng.xu@airoha.com, 
	zhengping.zhang@airoha.com, linux-kernel@vger.kernel.org, 
	Conor Dooley <conor.dooley@microchip.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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

On Tue, Nov 24, 2026 at 11:07=E2=80=AFAM John Crispin <john@phrozen.org> wr=
ote:

> A conf node holds the pins of one peripheral. The bindings allow as
> many pins as the SoC has, so a node can name pins that do not belong
> to its peripheral.
>
> Use the size of the largest pin group of each SoC as the limit: the 17
> pins of pnand on the AN7563, AN7583 and EN7581, and the 8 pins of
> pcm_spi on the EN7523.
>
> Suggested-by: Conor Dooley <conor.dooley@microchip.com>
> Signed-off-by: John Crispin <john@phrozen.org>

Patch applied!

Yours,
Linus Walleij

