Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89B73606A324
	for <linux-mediatek@archiver.kernel.org>; Thu, 17 Dec 2026 01:02:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ly3Lf8JX;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=m9M4ptWA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KMOBbWJGm1gEqGw+VcHHIg+iiai0RIHUR76SFvrIh3Q=; b=Ly3Lf8JXqH3GJ6TGa4NW6DsnuA
	D+CHiZSYKWpSOwG9jvqdzJNUW9Rk07P8x58UF263lGHz1ypO6xYOydFtTdafBRnR5ErekvIThWHol
	TB66SqYxpdKsccm83KjcoDpgDeTgnfALDlWlIFlKrzDfNkuC933cmBFnE7gtMUcDBInazgF8unM5t
	nPsiDKqVRK21M/HGQB9VzCKiZNalLeA1CnSrKjrpJP/bcs2cbC5jh724a8NEuq+WpzGKkonHJdONE
	IBuJiVIV5+/BCrK6Iflup4Kp5zKXEcyFB6Zw4R3pRbPLapm0NtE+vxaN0oldiIgxC/jz0IryZ3UrN
	mQBnEG9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdztV-0000000FRPR-3zCK;
	Thu, 17 Dec 2026 01:02:53 +0000
Received: from mail-qv1-xf48.google.com ([2607:f8b0:4864:20::f48])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdztS-0000000FROl-2nxW
	for linux-mediatek@lists.infradead.org;
	Thu, 17 Dec 2026 01:02:52 +0000
Received: by mail-qv1-xf48.google.com with SMTP id 6a1803df08f44-9212d968d19so2410936d6.3
        for <linux-mediatek@lists.infradead.org>; Wed, 16 Dec 2026 17:02:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797469369; x=1798074169; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KMOBbWJGm1gEqGw+VcHHIg+iiai0RIHUR76SFvrIh3Q=;
        b=m9M4ptWA59lmFJB0D5/rjoZb3MHionES2u83rgh9EGXvGmFdofDdqPpiv1qjiw9og0
         5C6NTm+UNPsNfAy7ysu+gHOkCkaNxgrQ21AVQAElPZ7UeiyG7mlLvprgSBrjLNPV93ey
         eTIfzwdCnLeHMBKdmNUWpJBJ23IsmREYoI/mxWj8JVJSnM8rQbTQ2PF/FuxgkXgq+Rl5
         i3Lq76mymt0eH9c1lI2T5GQVzAYztAy9yx8ujx6fwu9kY1cecv2uecj/jgoI3Hse9v0l
         ZEymhtCINnzV+IGCTkdbu4sts0Qaui2wN+MwvSZzQ4U2g11olHpALyoydouxqYDtxUVq
         s71g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797469369; x=1798074169;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KMOBbWJGm1gEqGw+VcHHIg+iiai0RIHUR76SFvrIh3Q=;
        b=QFEznfsf0703oF/bcr0DS+rI+e7AnvqNAXwRn/7G8gOKEzNRGpL4C55SCa+WBHfGjZ
         gBBGamPB+ZWNOSeK70S4vUwVB9VagJxlvxidj2Y7/jsK9VFBDCpetnmez9/LHF/jwDps
         JI2TKbywLT7vKIoVUbpYFIclPuyGX6Cl1MehToMHPxGOpsk1aU+1reKy51kge5ppyzdP
         PHHdb9sjhYRvBZzWOXnWKOaK/WC2IZT4aT9wHe6xFLKeoCoNUL/0CYTxC/2mzMkNGESm
         j52cCR3VKw2r/7Cg1ytTCB8PS5xd2TBHEV9BZIlG3ZC3NRIme1OKZv9fCFzmqHhSsRin
         fjfA==
X-Forwarded-Encrypted: i=1; AL+hErH3qisC9vG8hS26YCo++Wv0svBZookgjQesO8M1fWX9CQtItLgBr+ybGqLQrhFUPAuFau0n+pvOIgVFflLvOg==@lists.infradead.org
X-Gm-Message-State: AB4q+uHrQSzXLAxiJG7c7zuME8r7KDrY9PYjtfEH02bhIYU6eZhHAqKl
	Vr3e3Ln55Dtd0tqdvjqBm/YHy1g6E0Sn8+lFngPoARD4OVv6DdN3PcadD86g6XkW01zi+pX+Za0
	w/mv2ChvEGA==
X-Received: from qvbke10.prod.google.com ([2002:a05:6214:300a:b0:91f:8f6:9128])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:ad4:5ae7:0:b0:921:dacb:cc31
 with SMTP id 6a1803df08f44-92453391227mr5368266d6.52.1797469368440; Wed, 16
 Dec 2026 17:02:48 -0800 (PST)
Date: Wed, 16 Dec 2026 20:02:47 -0500
In-Reply-To: <20261210-phylink-generic-pcs-v26-0-5d6de3c16e33@gmail.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210-phylink-generic-pcs-v26-0-5d6de3c16e33@gmail.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217010247.577731-1-willemb@google.com>
Subject: Re: [PATCH net-next v26 00/15] net: pcs: Introduce support for fwnode PCS
From: Willem de Bruijn <willemb@google.com>
To: Christian Marangi <ansuelsmth@gmail.com>
Cc: Russell King <linux@armlinux.org.uk>, Andrew Lunn <andrew@lunn.ch>, 
	Heiner Kallweit <hkallweit1@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	"Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>, 
	Maxime Chevallier <maxime.chevallier@bootlin.com>, Simon Horman <horms@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Lorenzo Bianconi <lorenzo@kernel.org>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, Daniel Golle <daniel@makrotopia.org>, 
	Zhengping Zhang <zhengping.zhang@airoha.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_170250_785801_81C86A3F 
X-CRM114-Status: UNSURE (   5.85  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series does not apply cleanly to the current net-next tree.
Please rebase onto the latest net-next and resend as v27.

-- 
pw-bot: cr

