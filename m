Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5427606A339
	for <linux-mediatek@archiver.kernel.org>; Mon, 14 Dec 2026 14:12:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l4/mNLbG;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GmnOCmke
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:References:In-Reply-To:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LMmSETfXznVW4Sd/VKKO9q2nq8o2xTclFmfXq0pFYTs=; b=l4/mNLbGEghufzYjvmU4/54RoI
	X0BqysbCfkWPtBYkmOsesvmv0DkJpkImJH1THi7IJQoj65X9H1mOgrLPYVaEOpk99WJjI3nlurIDz
	s21lXna+9oFaOwsa1SdAdAFHqtJVr7+OcRFm+hsMGvuhs+AZwmcY4soDoLuvU5bmnVlMnIksj0AoA
	lpfW2cnh90FIirSwtIhmFWQ/5urhkhKkNCP/12hoM3kTdBWd8w2P2OUr1uHxOiI+YWDZVFDq8xF99
	UjqDNAXcQ7aMbF/nYezv/v1PQUCgSs9z7qxh/XsM99Cbrfr6HJgb2tQVUBV4y5OZLDM8X4a4+kI2F
	AbxvvjGQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6mc-00000007maA-2dcN;
	Mon, 14 Dec 2026 14:12:06 +0000
Received: from mail-yx1-xb132.google.com ([2607:f8b0:4864:20::b132])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6ma-00000007mYu-1dQQ
	for linux-mediatek@lists.infradead.org;
	Mon, 14 Dec 2026 14:12:05 +0000
Received: by mail-yx1-xb132.google.com with SMTP id 956f58d0204a3-67990a45e02so2831568d50.3
        for <linux-mediatek@lists.infradead.org>; Mon, 14 Dec 2026 06:12:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797257523; cv=none;
        d=google.com; s=arc-20260327;
        b=o1ItPcy+UON/O8HBKnhS1uFn97hISHwEDwvTSjKwE8WBndvXKFYkAess/ClTib6+f4
         2bsxQEA15SK3dlqS3sgwUiO5iEfvK+W6/WcL0IwOkNBl+MW9J5WjUMCvk6RXvxRsNPgT
         Op/EczlkGhxchDt3ChorhMqQUvPf3RwbNcHxQMVe0XdMWEMgKJbqohP00TIkVBb01pLY
         3DNkmk6oUB7KFxcqeNQVvD4wZIGDtolqwv/ayzOhwXeYryGOVFJlfq8N7Y9cFuEz49PS
         UP3zs0sfoJ7QBD+tO+Fy4offEwu6KYE1NKFu6pc7Pb2Ft/X8BWVIOhYfHQ/1pkoybvoC
         tGrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=LMmSETfXznVW4Sd/VKKO9q2nq8o2xTclFmfXq0pFYTs=;
        fh=HuGU5ZX7KrRzHoKzgLdUIeHCIdxDqfIx/V284Nch7BQ=;
        b=DrNCU7QR+sY7y8TkfUtlZSho2w1Bb/OOncZeLZfIkzZ64PW0XV2q6bukeLwIToocDs
         hktaJGJaoTmUFTn/zVCZaNEk0qMs9vOhSrEY/t005TsAnWxFxa4X0325XFQtfj/CmfNp
         MXV2N75XG/DOwcqkX9zLkE89urqqzsxmheMnGEK/kIKdTJ7BN89PnZnfi0UvHzZJbOLc
         Wx3u/+1bNdZKAm9h8qe9K6YUzrLiEiZCmTe2w79tbuU6ON8K0PWYqXnWKSRve7O9mRto
         7sjH/bsqmwJPfsbQ+o694TpiqeN7gT12SASFcZRlOqIS1GNL9Hoof3Auuri+kEtGI0w0
         U15w==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797257523; x=1797862323; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LMmSETfXznVW4Sd/VKKO9q2nq8o2xTclFmfXq0pFYTs=;
        b=GmnOCmkenF0aMO1BjdpAwlEjwNiP0rYPQ/o61R9Hji9jB90u/UNMVPR++2/nWdVOr1
         gPyqHtMBjN5WWG1YMhoOAyaNNrL47/19jJegakEeriCTCWShExdfbYbPPJYqkzyF2M4o
         tEuxytXmqwTXGERVqo1bGvp+Q7WsT2i5LLAnP/C1Rq9QA3ZxWgWyvoOEy6aOePr0qKOA
         8PhyDrwjL/Fjcb16a7+FnDOe3DhR4QlfBKSegfm6t8n0dTCgmf0zEaPOrjJZILYbf9Eq
         diCU0W/7XCLpLkbSecSNg8LgH3JTf0rw06iCsoiYSMmUgweuZqFC0a7rBBbB4+59DmSr
         xPvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797257523; x=1797862323;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LMmSETfXznVW4Sd/VKKO9q2nq8o2xTclFmfXq0pFYTs=;
        b=krDQ9IXZwxyo9HMMmRSsBwjXpi80Ll2PDGR99fuk2iASyAYvt7jQJIB0GuuRH1po8n
         T0hg1sSrmnse4hapNIp+fkQHAqBdcMHevtxmKHDsdDUB2bN0B+mc5bGkx0y91sWbDXwC
         kf93oUtLXVkuqd0iMswryj4YA7Azl1/bODPHMcB15rM03+NNHIJRmFb/jDksckk1WOmy
         PL1bBAUfElYoPcgWNY7wUJ3YpB1YUD2L8YV1BWOGKH5hS8pL6L7mAHDcSi/BxJADHgvN
         4hZN9nXZD/R+HbMBtAe0Ah1EMRjQk/pgj5Hl8k4d8e8zIfn/fGnrSBLSue3a/bVVum6M
         C2Jw==
X-Forwarded-Encrypted: i=1; AL+hErFncRPYL/RAPemHt1qeYO+5wkYPIRlt2XmPY8STEXLwzfbe8Hhgt5xAYzW6vO3t18kxWMzomIX/UqdUPu6gPw==@lists.infradead.org
X-Gm-Message-State: AB4q+uGH2oALkVNL9YKzUggoKF1peMyVtRj44ROzSJqVZqMnKZ7Z5sYr
	03pxOMq6EznD5bZnkrO/oBgKxrRMdVw4IGhgiqaUgxHRJtjPqN/Yxw9sgELfS290sfjGfObg8nj
	PE5HX6FjTlCDupAAbnyJOqBeLXANenfE=
X-Gm-Gg: AZFdTZdW76lTz/eu37vXTTkbnx2q5/4/v2yuY6iEyQ+vkJro9LQkL5N7YtRRRK8mohH
	SDvdUPqdKZ7I/eTxnGNmsmXinW9FbQiaH7cWoOzZX6R3nM0ZtxXlEdBDMvGsj8Pyk0474y1me38
	/Ys8xoIF27r/wvuud3a3cJBsvhT6v4SQ4EWLEEUm0QmnmgOlxzialvBkKFvGdGhjuPh68pu2tLT
	HqGoqmzNXqC+a+vpeFPsJ1Yo6hkyROV+3xdHw6+Oq7/VtF3EK0t5Gl/REqHGnij+e4TJRHnR+ZW
	CQ17IvX+T7KBanz2M543TUeBOQMnD2lRUE1ZOKHZMxiP5W7gN9YWJPciNjhwED0Hfyglm03vRhJ
	ZB/kA0KZRX/u4qi8yr14u7Fkb0EY5NrS/rrtfyii+IpsPnni5V6il1RSP0EZjlPwmxN/rVD/AZG
	270GXuArS6JjibiB3exKTBDxw9+sbQHh7tFPdHuKcXWmeI5mxnX3VIDHUNavLsb0ct9OuRrgHU9
	6iw9CFxDERJaPBwY8Msyib2+K0EJmHElS1zKis/NQ==
X-Received: by 2002:a05:690e:138d:b0:67e:64ae:90be with SMTP id
 956f58d0204a3-680644df6f1mr3546831d50.66.1797257522894; Mon, 14 Dec 2026
 06:12:02 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 09:12:01 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 09:09:21 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 14 Dec 2026 08:09:07 -0600
In-Reply-To: <af1e2928-07e2-4963-a326-8254076cd265@lunn.ch>
References: <20261213-mt7620-dsa-rfc-draft-20261208-v5-0-04f79bebed10@gmail.com>
 <20261213-mt7620-dsa-rfc-draft-20261208-v5-1-04f79bebed10@gmail.com> <af1e2928-07e2-4963-a326-8254076cd265@lunn.ch>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Mon, 14 Dec 2026 09:12:01 -0500
X-Gm-Features: Aa3M54okZH2H9HcFdsg_mFzDzxA616kA00NWqi-Ml_LbzfHptDRFIIvMu6h-c6s
Message-ID: <CAKb52UR1XUjj8W00o4tF8RvX=nkYpdCTL=NvT7KjHe=2CzZ9dg@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v5 1/8] net: phy: add a driver for the MT7620
 embedded PHYs
To: Andrew Lunn <andrew@lunn.ch>
Cc: Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Daniel Golle <daniel@makrotopia.org>, Qingfang Deng <dqfext@gmail.com>, 
	SkyLake Huang <SkyLake.Huang@mediatek.com>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Vladimir Oltean <olteanv@gmail.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	"Chester A. Unal" <chester.a.unal@arinc9.com>, Felix Fietkau <nbd@nbd.name>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	=?UTF-8?B?QXLEsW7DpyDDnE5BTA==?= <arinc.unal@arinc9.com>, 
	Landen Chao <Landen.Chao@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, linux-kernel@vger.kernel.org, 
	netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_061204_437473_98AD87E0 
X-CRM114-Status: UNSURE (   8.64  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andrew,

> This did not apply cleanly to net-next. As a result, none of the CI
> checks have been run.

I reproduced this on net-next 5522001ea087. Patches 1 and 2 apply,
but 3/8 needs the MT7620 frame engine support from the Ethernet RFC.
I'll submit the PHY driver separately against net-next so it can go
through CI on its own.

> Is this because of an LLM review?

Yes. I added the retry logic in v5 after Sashiko's review of v4.
I only reproduced the MDIO failure with fault injection. I haven't
seen it on hardware.

> Generally, there is a call to phy_package_init_once() here, in order
> to initialise share registers.

I'll drop the private init_done flag and use phy_package_init_once()
in probe after devm_phy_package_join(). I'll keep the per-port
settings in config_init().

Thanks,
Gleb

