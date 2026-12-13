Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DF38606A31D
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 14:02:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UB2IZNfM;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m80/AxZ6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bFmgZfcSUOhxi7AnlubhOKuSXidFVQrv0KUguXZ2vVM=; b=UB2IZNfMH0RRdI
	K6Cx6wZgiEZKpqeRIh/uXI8NU2+jWC1ry6R2mqiO6i2POfeG7+Hd1pT6yik/M9Y6rEkWeB0KOY5P5
	HJ9mC77L+epATt+3hymKxrtc1de0YlV8hGkGA2OHbauU24/yBbpC4qv+p+9ctXQ/OtI/vtFtUVX+u
	BFB+lPnDwNqZJh4DAXMx7ClKvNfvSx92/19GRMtcqXmdT7DZkSjD0oyhLJpBJhDGjwzjS4hCZHEA1
	y4X8QCupJbbwjaRvUfZm2328/yBWhwGd6c0oX1ttYl3wmPUikWAlOb0qgPCjraq7WfdFI03yHJhTO
	aIqDfEFJ9DrsEvttBjSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xck9N-000000053Hy-3LVS;
	Sun, 13 Dec 2026 14:02:05 +0000
Received: from mail-ej1-x62f.google.com ([2a00:1450:4864:20::62f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xck9K-000000053H0-3CZK
	for linux-mediatek@lists.infradead.org;
	Sun, 13 Dec 2026 14:02:04 +0000
Received: by mail-ej1-x62f.google.com with SMTP id a640c23a62f3a-c55d67e5a29so348914466b.3
        for <linux-mediatek@lists.infradead.org>; Sun, 13 Dec 2026 06:02:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797170521; cv=none;
        d=google.com; s=arc-20260327;
        b=hUFdQQApcym+fzW2EHkr8Fh+XsZ5wi8oDpxIZWL3JnC+ACG22qNtVGMH3gF4xU64YW
         0jcwpscIBJi/JsTb3ognvEtbsEzWd5noK2yiKmqGAjCXV57vmiCzImEN9jcofGeALVpn
         5WgOGiNm/4khS6wyDPBvDKRSEM1W4C5amWZt1/mZNeQWMU49HHRswhJAgBg0+OciE3nN
         aFkCrhPWwBLBHVd75+YjRzHNmYG4pm/wkzS4GOtYwrRSu04ZvlD6HQAm5S1hP88FOo4l
         OPPXNAPm/7NSKSsErD3LmWSOowDejZtaaMB+qX3Tly5+ZesD+Cr2As0YQSMptY7Fa3XI
         zLTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bFmgZfcSUOhxi7AnlubhOKuSXidFVQrv0KUguXZ2vVM=;
        fh=1Ym/ECWr/IfaECRfNPk2U5/ZiJSwQsOBa50fQv/EX5A=;
        b=RVOhVkIsqRZiGj5OVdzYMHoZHsnDWCzETFdKFWYusJN9CX0j7LB+U9JKCZU496HYia
         Mg0cPKjsde304k9COMGjWLq4d09vsrQN5qRq3WEG6lGmlw6uI8v9825boxTgbwNFWLC4
         Q7b8qRjiBT0Wt5hmwBfhNaZmXFNyfMxLcqlvnapRKQYeMNzWoyTi2Zl8GVDh7eVW6LHw
         EqhUVQyUKrybnJ54v9YdwvY7sEFIepMoBczb9JajHaaZtHPOAkm5qqfPax1g7awptTkW
         KxNOAEucOx0DZl5nw2raYP/X2mlR7EHZNqTv/59JuRd+nKYsnHdXDTTL0yK4pjthf82r
         3PbA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797170521; x=1797775321; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bFmgZfcSUOhxi7AnlubhOKuSXidFVQrv0KUguXZ2vVM=;
        b=m80/AxZ6dKWyncI6KNQwpi7zD1eKboKARXgXJPefe6svM+xP1rGUC2x1Mh9TJwhEAK
         EZcV12MHD2DXVABnlb22pu7IJMtqQfPVnOtKJ8ubgtXaWyY/XNH4lgN31a4ReTpcKGEX
         s5kPRNzUY43b+hrpo67eFgltyaBFJQJauBG1FXnujmbKVAtzV7uoV8a2Vy3cFIBpQ7HB
         59ou1pfEvoYHKgQ0GXcqvbwLfujlzKIme9O4fAs87+PEiQnyHmXnDV9Cl0ewX1JnOkkx
         qqODTmrBS++wUzI8uRvhuOIICE+j8Eah3cNkvDjkCp87IZhVhduOJxQZWyVkXxfK2uDt
         IWtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797170521; x=1797775321;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bFmgZfcSUOhxi7AnlubhOKuSXidFVQrv0KUguXZ2vVM=;
        b=ObDBxg1EDB96i+3LRYG3g4NBI6BoRMGr+WZCZsBFwIj0rM5fOV14Vm+CdXdtgBGQTu
         J5CNai0GD/2NvZ3aZtz5yvxat/i+qMRzvATo1VzUEhpp9GP24f4LBKKR5BWz6FFG5DAK
         o8vLFWB96Uq5pUvrRxbPwUFxD4fSUQYcZNbdugGTYs5v1zAlY4EJbIkushW6ve4T7q0D
         IN5M9pomox4vduW8qoQs3j4PIw2aVuX9HSVmXu8JofyyVPBgyjjXD1nO8DNW8xtRoa0g
         G4Nwj8Gzvx7yUrZxfQhI+SuN6YTdH1LfhQiBbBYC+OYcnbaD2gVoVtQH0HgWH6X5jQrv
         Y6Ww==
X-Forwarded-Encrypted: i=1; AL+hErGocSDv3KKRj+sm9xifS7U/MMly6TVVNQGhWdlgHVFRAArM5Wj3IxTFkUJYtr7anQYLrpg0N8GhSRUmI7Fd2g==@lists.infradead.org
X-Gm-Message-State: APuU4Z9vjabCaRrzeKAfHqnPFZ/VgiUzoJEn1h0dDICP6K5i+t/5H2F7
	XF5XoHoBvCxekDaHm0Lv3rmX2VQQcdsDkwANRBD+FFMQFzB5HTiwcPTF1EL1J91zMtmsdSueR9J
	2Iu5T9kFbRp9B9KdNHS27eyIC+L17dj8=
X-Gm-Gg: AZFdTZfIb/Wxm2C9lyX5RXPdvl5g2mOtaS2yuS2rWQmi5lngIIcRslQZhS50mBXqz4q
	jC5kHjnMvGTVgs0B1sVBukVuDT9OW57aOe0y61NzMUIb0ZAiiNAXCOe3FnFt5gKZyBWS1p5o6Tx
	X2+1+bXyHgBuD1Z8xs1R4BF/EVWJg4QNEgbU9jMEWI1l42txLzwA8v07sRqzV0dJf3OCUxsQqGa
	kmh5EW7bLfiY30q81Qd3ud49J1SxiZYJZE3yU1mc8AYYOJZ0YDJ7hD+iAs91KEMcf0CgCNwrjW7
	6oVT7JfTLKTtgQo06k9tP9ST+TXJ+ptUHwOOBQkZbWyOrzM8wYgN3PDBQYsrIpILVK1iZKRt0e6
	XOy3QTquxESH3FEZV26bJMnCU0bm8SFim8keWFX9fNXyAUSr7YBXAActDM9PxhMCQNZsqgpSO72
	JVlCnivqSsGtzz488=
X-Received: by 2002:a17:907:96a7:b0:c40:231:6eab with SMTP id
 a640c23a62f3a-c55ed9e576cmr225699066b.16.1797170520389; Sun, 13 Dec 2026
 06:02:00 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261213133433.19460-1-dracen1111@gmail.com> <IaRGx4JbHFzzc-YZXGghiUhxxDQRcHKL-l3be51AZ8JQFEM59WAOoF0tmFKodGvYwPRxzd7kRlNPM-vybm8Lz_TdEdfI6HwFkbm1HQAJ9cg=@protonmail.com>
In-Reply-To: <IaRGx4JbHFzzc-YZXGghiUhxxDQRcHKL-l3be51AZ8JQFEM59WAOoF0tmFKodGvYwPRxzd7kRlNPM-vybm8Lz_TdEdfI6HwFkbm1HQAJ9cg=@protonmail.com>
From: Dracen <dracen1111@gmail.com>
Date: Sun, 13 Dec 2026 22:01:47 +0800
X-Gm-Features: Aa3M54o22Ruaf6SP-HV8wEPCabKnTkdU48UqV5KB_mCF2FM1b5_yv7wZ9MhLMqA
Message-ID: <CABZ_COkLx73YuRe0hqfkbGxj4vGSA2VEZZ6C5HN-QRdV0+a+1g@mail.gmail.com>
Subject: Re: [PATCH] Input: mtk-pmic-keys - fix MT6358 TOP_RST_MISC bit definitions
To: Roman Vivchar <rva333@protonmail.com>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Mattijs Korpershoek <mkorpershoek@baylibre.com>, linux-input@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_060202_891257_7094A961 
X-CRM114-Status: GOOD (  14.89  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Roman,

On Sun, Dec 13, 2026 at 9:39 PM, Roman Vivchar wrote:
> The same patch already exists [1] (correct me if I'm wrong). Please
> make sure to check mailing list before sending patches.
>
> [1] https://lore.kernel.org/linux-input/20261126000706.15649-2-iasnezhkov=
@gmail.com/

Good catch=E2=80=94sorry for the duplicate, I'll make sure to check lore.ke=
rnel.org
more carefully next time. Dropping this patch and I'll add my Tested-by on
the earlier thread instead.

Best regards,
Dracen


On Sun, Dec 13, 2026 at 9:39=E2=80=AFPM Roman Vivchar <rva333@protonmail.co=
m> wrote:
>
> Hi,
>
> On Sunday, December 13th, 2026 at 3:34 PM, Dracen W <dracen1111@gmail.com=
> wrote:
>
> > On MT6358, the long-press reset control bits in MT6358_TOP_RST_MISC (0x=
14c)
> > differ from MT6397:
> >   - RG_HOMEKEY_RST_EN is BIT(8)
> >   - RG_PWRKEY_RST_EN  is BIT(9)
> >   - RG_PWRKEY_RST_TD  is GENMASK(13, 12)
> >
> > mt6358_regs mistakenly reused the MT6397 bit definitions (BIT(5), BIT(6=
),
> > GENMASK(9, 8)). As a result, programming the default timeout (0) into
> > GENMASK(9, 8) inadvertently cleared the real RG_PWRKEY_RST_EN (BIT(9))
> > and RG_HOMEKEY_RST_EN (BIT(8)) bits on every boot, disabling hardware
> > long-press reset even when mediatek,long-press-mode was enabled.
> >
> > Define and use the proper MT6358 TOP_RST_MISC bitmasks in mt6358_regs.
> >
> > Fixes: 994673dc6657 ("Input: mtk-pmic-keys - add support for MT6358")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Dracen W <dracen1111@gmail.com>
>
> The same patch already exists [1] (correct me if I'm wrong). Please
> make sure to check mailing list before sending patches.
>
> [1] https://lore.kernel.org/linux-input/20261126000706.15649-2-iasnezhkov=
@gmail.com/
>
> Best regards,
> Roman

