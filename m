Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA7B3606A33F
	for <linux-mediatek@archiver.kernel.org>; Wed,  2 Dec 2026 07:59:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UqtaXbGZ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yK2STB0T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Date:Message-ID:References:In-Reply-To
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=C9Wxrp4HCFTK6Yvw843J9gWxTMDhoN8/VfHSd0FKLa4=; b=UqtaXbGZ0iZ3nHiftnQKnYZcUu
	kNVN7c0m+SrNYaikix72eQsePni5mszGRL6Jn/wfycEP4u/rhHnVZgJb69mLyyuniblsbs0yjc3FB
	iJ8q0MAp61XGqcPWxLeDJpU3t8kOoIGzjDcsAX0j36yuku/l8cIIeKVYUyULmp9mWSzJIDIvPFLuU
	/BjB8qfvtZYL5pfOnH/FNGNsqExD8UDx1OJQdxwA3VUfjIgzuM2RQG50QpEM5KhOuGoYhWu0vDh+J
	9aEDjY70hPkCt3SFpNT3iFDx18B3lSKjqaCeoHzMibEYRruIB6G9gtmLCtfIY6gdPljyPlFnQXYDW
	ZKwgmhLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYfF5-0000000Aarw-2Tq5;
	Wed, 02 Dec 2026 07:59:07 +0000
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYfF3-0000000Aapq-1NtN
	for linux-mediatek@lists.infradead.org;
	Wed, 02 Dec 2026 07:59:06 +0000
Received: by mail-dy1-x132c.google.com with SMTP id 5a478bee46e88-38190551625so23744577eec.1
        for <linux-mediatek@lists.infradead.org>; Tue, 01 Dec 2026 23:59:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796198344; x=1796803144; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:date:message-id
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C9Wxrp4HCFTK6Yvw843J9gWxTMDhoN8/VfHSd0FKLa4=;
        b=yK2STB0TYODFgPtUjd9lKNf25qTKiRVzvNs1iugwK6tQXtQlwzMLaTB6Dzusfqkxm2
         n+PdPKDwLz7wzwfQXbd8vFr3KtPFhTjs0Yql+cF+wInLHtRFWr1kZY9jY0UYEo9gmhsJ
         7q495a3LjCvylElja9r+Y0hILVsFLzMRNiqjNMtHiNK8sLDzIfYVPlW3IxdE90rBD1Vi
         InYOt1TRDKaWU3VOsahU+TqBtDmzyASAvF/ShAE4gan5EktYN1LoVqt/55T7OM9AOuUr
         mS2haI+NoUZp4xLJf+jbf6QiZBPQhvb/IqoKz6zstAIn79OhnlCT5TnLQhvAkoPTNBWf
         n0IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796198344; x=1796803144;
        h=mime-version:content-transfer-encoding:content-type:date:message-id
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C9Wxrp4HCFTK6Yvw843J9gWxTMDhoN8/VfHSd0FKLa4=;
        b=kdPVecL7zE6S4uh14MQmc0ReDUAChy1Ks5Vrr2kDoasDabUyJAITo68HjoGPNbaqQr
         i6cXpVAWJHLeVhzf5dMOVbZqcDj4hWo+N/nlaeVOFvk9oCcsq5Zf3TC0VxhBqRdusAX0
         /zm0dTXxycAZZEt+RJDAgNTZanc+zVfmIvaudAaPPZbLdAX+oSscufUPAdi5uyQnZxXM
         cFrpON0hN0auv3ECVHUmbCoEOxGkhu/VP9Krjv7be1erAk3Xk5U9pGl4Z9LiNip6SE6H
         CHHhfb0oBnEfgLIal9YN8GYB7/Cqzy17bSO7aiTzdgcF61H88w0shrf4rxSO9xjSSHAk
         QEOg==
X-Forwarded-Encrypted: i=1; AL+hErFagoqUaeeDOmgBft+WpvaoPM7NjaTdTore/jXWe5RiOkorcp/Icoo6E1JFnt9L9JfHUxMtnWK6i1AP9ayGyA==@lists.infradead.org
X-Gm-Message-State: APuU4Z8Ee8ye1lp6FPDC1x7T+bqeyFA3e4MTohn0Y97Ji2SuKg0Wu34h
	9DFXzGxx/9BT8kemlyu/wuAXWo8d5dJfK4c6JcOm2GbS+byf3Ph6lpiR
X-Gm-Gg: AZFdTZcC8iKYGV//2yREPah354DtDoWFR3VLiwhQwI/KK2m704fvYUbyUuJ0nmhmZC1
	NC9C6Xs2eaQu004XeexdAKU5v1ZBY27O2QG9R9s0C1K9QBt0kIhwyx7XeMAF1r2kB9OBmnK+eE3
	3+rlT1oAmK/c5S0Y2y7PK0VkSgxOArd24uGiX6RswqqIC7XWlZtNHOXLuUwFymwHLV/bOqh/46s
	CYNp/gqURL9tExdUKimJD/jktqMo3ZZ/4T5F8QzMsAl8GEWdHOx67otn+xBl5MtfkSpr3VQ60LD
	55vh+yEL1QXy25FLzNmC2GK7wddhgyx/vVRO1uTaPXdSvALHylfWGhR3aejDEpvPSU81YaTrMRy
	7gcq+lkJiwhIBzbXIiI3HWfGbtT6nrKYA9cxqRzqViyXrek1EslLcKwMD9ajZPwz0QwTg8WaV2G
	qCkRKO/BzP+USoGNcP3P8xmNcFbCi5W7guddZJAXAvQwUvHNusEkFP7fKGfn7Lfny/s8ufNSAPT
	hLXjn64rV8DYzrNEAWJnXmOW9QYeq+PUp+i8vN6mSj4Xk6hfxkSuqH8Q4cdNnvX7w26Olt13h7R
	+gQ3h4sYohOUi22RDxIH+5qPgyw6P9Ve3XQDgQ+ylQL7jo+pfk13OBs0RfZAEAKQQYGhLx4y62D
	AH08h5NbynP1si+Kx11K/4XQ02LvZCoFjyVyB8A==
X-Received: by 2002:a05:693c:42da:b0:386:95e7:8497 with SMTP id 5a478bee46e88-38695e790e1mr34164202eec.28.1796198344344;
        Tue, 01 Dec 2026 23:59:04 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([78.111.104.140])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567cafec4sm128356184eec.26.2026.12.01.23.59.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:59:03 -0800 (PST)
From: Zichao-xu <xvzichao2333@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, Ryder Lee <ryder.lee@mediatek.com>, Shayne Chen <shayne.chen@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, linux-mediatek@lists.infradead.org, StanleyYP Wang <StanleyYP.Wang@mediatek.com>, Peter Chiu <chui-hao.chiu@mediatek.com>
Subject: Re: [PATCH RFC 0/3] wifi: mt76: mt7996: fix TX stalls of MLO clients that switch links
In-Reply-To: <20261202-rfc-v1-0-eff86f0bf9e6@gmail.com>
References: <20261202-rfc-v1-0-eff86f0bf9e6@gmail.com>
Message-ID: <179619833772.4253.1471550490166603279@gmail.com>
Date: Wed, 02 Dec 2026 16:58:57 +0900
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_235905_381704_8A392D13 
X-CRM114-Status: UNSURE (   5.98  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026, Zichao-xu wrote:
> On a Banana Pi BPI-R4 with the tri-band MT7996 NIC, running a single AP MLD
> (2.4 + 5 + 6 GHz links), MLO clients regularly stop receiving anything while
> they keep sending: [...]

Adding Stanley and Peter, who have been working on MLO and PS handling
in mt7996.

Peter, patch 3 reuses mt7996_mcu_ps_leave() from your 4-address fix
("wifi: mt76: mt7996: leave PS when a 4-address connection is
established"). I would appreciate your view on whether STA_REC_PS_LEAVE
is the right way to release frames that the firmware holds on a link an
MLO peer has left, or whether the firmware offers a better mechanism.

