Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80353606A331
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 17:30:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nFEo5qJD;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=raduiBrh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+bqB8Xze3bndpScpE1+nZODYAECsxAEXgjA7eU7T2Io=; b=nFEo5qJDWLJRJVwcu38IP9k3Gx
	WPQZ8Q/8Uiiazh6rn2O3j0OJDlKBA4EQTWqRlVnM9PMEI2DqYFwyl1Xl6F+wniZ7tyf+JNCQopMQo
	WVAjzifaXdRAp2e3rbZB6VsHFGGQL3tGbxhNWOiYusoNr98vA6cH4rhbKRjJ8qBIPCavTRB+BHbt0
	fooDX/h+0b2lt2ZsRckW/Lcu8mIcYs+ZWiJJszkyyIySaZgN012mlIp1umTgJwTzMttWr+OTvVhVu
	9XL3WtNV8pu24qcVc9S4aaTlKv/D9k4VlRaWc68DzgRbBUu+HsZ/M3CeYhggt1xc5dCZRs0Az6UEv
	UrScJjkg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsps-0000000EdXg-0Z9a;
	Wed, 16 Dec 2026 17:30:40 +0000
Received: from mail-yw1-x1135.google.com ([2607:f8b0:4864:20::1135])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdspn-0000000EdW8-34wL
	for linux-mediatek@lists.infradead.org;
	Wed, 16 Dec 2026 17:30:39 +0000
Received: by mail-yw1-x1135.google.com with SMTP id 00721157ae682-8b4d543b6b6so17978727b3.3
        for <linux-mediatek@lists.infradead.org>; Wed, 16 Dec 2026 09:30:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797442234; cv=none;
        d=google.com; s=arc-20260327;
        b=FpmNvwOFtmDiRViofJ66KZlTNbRCUB3QNEg+VqBqTPywTuDoexHg5k63TkofqGnR6s
         6Geb7tGPmmH8x/cTsqdbFnCatMVOpAHsWIZxdRtC/JsLckQRoxkxtZW09YrywTavqa37
         Q2jkXpIPZiCJdWEOhgntQrzjzJzsRM0JpzW1jvoLF7A+oUkt4/9gh33cd4tRs3IklBHV
         rLEPndpmO1ZCzEU5ze7y2XsXnYROc2cwqMV2t9FqV9JqH+upvEm20FUvIS3FmtBFHQ29
         I2v4v1G2MxO3W/ST5RCxZjIxwF2RxKtCCcjwkx5GfaDChuCH5ZFQj1Nhl0aK7hICvq4y
         UOKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+bqB8Xze3bndpScpE1+nZODYAECsxAEXgjA7eU7T2Io=;
        fh=uxleV9tN+IaBUClCBLcoF+7dOijqcASI2qdTVmuuviM=;
        b=hFkJlYJuk1QcahwL66cguaS3Vgg55paUr9pcBZ6Yrm58gZKhDSl3h4S52wHX3p01PI
         iXlR1TbhJviASwQIr6dsguO3kGiGRjmUk6nuEkT5c5NJ2NC4rXlSnWV8qrcd8gN5IztR
         eujTSSOrXJNcD1J11rwmw2RbZWqyXGjVIRyy6kbyBAjRpCj9f/+3YtkHmUiaMvrKeKXR
         moRXhbWusWOFZ1NEkB9EAnqpLi/2GSj/BsjjcTcz3OHuzFJGkIrXkknKeQYbXa33hqMl
         8R2Zh8qLJCBx2rKhWmtikH4Hmzo4AC87isQwDyMIXJWcE5baiQc3GBH4+NdC/4uI22cW
         fBmg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797442234; x=1798047034; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+bqB8Xze3bndpScpE1+nZODYAECsxAEXgjA7eU7T2Io=;
        b=raduiBrhOnxy9RigeEdMo/vWgW4xgZ2z2m0TNypYwQ/ASB2dy9Dv0AMfK2e++yD1i9
         cLkS4UHn6JSgsnG3OOBkNw2BHeaZ4Kw8S3reItnfQpq6bwOIVSDM6vpoQrFoNnumJyz0
         fRt84Tjek3LpCJ9T+s6nhPowhvSgR278xGSxv9eGLd0tM7clw43lFBlHVpeZ17V6JwZ0
         K5tNE3p0ss1hvMu77v7N9rsV3BG5ki6wsTOUsCKQhBLScPRlef6YWe1MiKbLM0ittsi5
         t3QAQwB3Z7DKb44OmLIojByzUacnkF9c8NshbFcLvLCPNdUgQTnuZD8hAOGqXBZh3uFi
         fGrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442234; x=1798047034;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+bqB8Xze3bndpScpE1+nZODYAECsxAEXgjA7eU7T2Io=;
        b=NwPY5p/4EZG8pxYCaROuSfJtKNNOeMnUE/uJTHvl/k7eQ5Bv4RgXSXgqSYizZCAkUT
         iiT5ig34rZNWaKEknebE2b/yb2Fk4dKz2VKbs6ivAgSB1Tl2vplXFA40Oalvdlawpqgl
         CQdPxOYienVwNbsOU+GLhRl2/XiuY3Zgi7nHnVoSKJ06IbjoG5SmvT2e0NDuhV4XQKE3
         a7qVWIKa/oH3ehcJaFD7dLKNfCeeWQDqJq7hbyIGYTdDPamK8VDpt54Q+WedImndvS25
         TkvzrAPbrFYR1MvFMoN6bmK1H0AZLlj3g37vpRughZ8h30hzYWRiDRlFMoB79NNKAjlL
         kZjw==
X-Forwarded-Encrypted: i=1; AL+hErGZU6/g6JYknhJZIbx9cT4gebdc3KP+QDlMHI1Muc2lc0FeiZ0Od/aWVpoFke6VDlBj3N9cFc9ZDSrvfTjFJg==@lists.infradead.org
X-Gm-Message-State: AB4q+uFqe7uAlFJQe1zFtEvbc1GrmPWtGW6b2srueVRwAoGNVtD9tOjF
	8MArazfWagN6vGqNuxBVlgPo1im5X1H91qCPY2sCJfU6G6gTecih0VyOEKuy1vbP6/jYJm5KffL
	3742fragLPfMTzuBtX1O/RlL3ZvbzjVc=
X-Gm-Gg: AZFdTZdz0QcA6t3qk3z0hrJIlgmDmTeJo1G6KWvkcPR7t+D8DQv2OLlg+cfUl0YzlB6
	SxI4S4UMI3gfdFFr3pAHHxlCt6msiLGSwUGzIGSxmUZb7yb+AoPG22dionQ/14rGkEop2bQgXUc
	DyrNxwqm+Ge8IwqtXJLg3vxnim9Wl3o0kKFvqri9uRBoaUJmdB+Omkaj41zyW5ENDIfhdRaXeJs
	Eawx63yLuLtf6WqVPgwa8smikcDNZ8wPCvD9oeX8VPJd3P4YFJScsjPhJ5eXCJlwuxG6faHIkfJ
	wJ6SLv2jitNOJ2FvCxDuSr2NEH5YwK31MgYkxfDbq3Azl+IeM7GH6yn/vFINOGy6c0PQweuJ8Pn
	xDWR9V2knpPKy/eLSK8JMx9sQ0eLRbxThjzZWT4BJNEvLfEKdeEAL+flgkks=
X-Received: by 2002:a05:690e:1348:b0:67d:ba77:6efa with SMTP id
 956f58d0204a3-680a5a7cfd2mr1059555d50.59.1797442234222; Wed, 16 Dec 2026
 09:30:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211-mtk-ppe-mib-counting-v1-2-ed2b00f6ffc3@gmail.com> <179740248428.3136.3156921193530140172@kernel.org>
In-Reply-To: <179740248428.3136.3156921193530140172@kernel.org>
From: coderbri coderbri <coderbri@gmail.com>
Date: Wed, 16 Dec 2026 12:30:21 -0500
X-Gm-Features: Aa3M54pi_n_HEArMslXWjuQp8V9KIA_WN5OPNnGmZnSwCZhqeZiZSRBRenTyDkY
Message-ID: <CAMpyy8qYQtWjNthRKW0j+OqxT-r-nQkOBy1ZVou=J=mMfKZbdg@mail.gmail.com>
Subject: Re: [PATCH net-next 2/2] net: ethernet: mtk_eth_soc: set MIB counting
 before a PPE entry binds
To: netdev-bot+sashiko@kernel.org
Cc: nbd@nbd.name, lorenzo@kernel.org, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
	daniel@makrotopia.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_093037_982549_6B5B59DF 
X-CRM114-Status: UNSURE (   7.34  )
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

> With this reordering, which ib1 does mtk_foe_entry_ib2() look at when it
> picks the ib2 word?

[...]

> Would it work to set MIB_CNT in entry's ib2 before the memcpy()?

Yes. With ib1 written after the bit, mtk_foe_entry_ib2() reads the
slot's previous ib1, and a type that puts ib2 elsewhere sends the bit
into another word. v2 sets the bit in the entry before the memcpy(), so
its offset comes from the new entry's type. That is also how MediaTek's
SDK driver stages it. Tested on MT7986: every freshly bound test flow
had the bit set in its ib2 and was counted.

v2:
https://lore.kernel.org/r/20261216-mtk-ppe-mib-counting-v2-0-9c013ce46845@gmail.com

pw-bot: cr

