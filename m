Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 812D3606A31F
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 01:51:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jjS0djh+;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gGyYXlSQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nMJrM/tF69ttf8WBGBCa7VQv8/+JdA/uGCwjAvtD6Ng=; b=jjS0djh+s4tB35
	Mj59mBngeeSmQgGHNQros0mpm6BL4I2Q1x+6qEY8/Y5b9XVD53mo9TZG6KjW4w5nz3jrQmcZ6xKxi
	EokNWM+6N2JKTvnQa0vnXIwi7U9x/D1O/+60VKIC7IHN7Hpw00imEiAqVV5Dp8IZQw2w28/+ltHIY
	eqVspx/fW0PNc7sZo36TEr8+YPXJ3C23OrHyirnsmhh3A84w3QRhNjbu7Gnyd9BT7qKeBaywyEZxe
	fdFIy98aefRvU7QXPagK+UW9cP0hbUAg2ZoNEDmEQwDV6G01blkRaQyyoiOHcWMRcOiuCQgpb8cZ0
	BqT4ZoOPRYZ/0PfYLlKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNt0-00000004NFC-0Y0O;
	Mon, 07 Dec 2026 01:51:26 +0000
Received: from mail-yw1-x1133.google.com ([2607:f8b0:4864:20::1133])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNsr-00000004N5X-41pH
	for linux-mediatek@lists.infradead.org;
	Mon, 07 Dec 2026 01:51:25 +0000
Received: by mail-yw1-x1133.google.com with SMTP id 00721157ae682-8b4fb5d96b3so36451477b3.1
        for <linux-mediatek@lists.infradead.org>; Sun, 06 Dec 2026 17:51:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796608276; cv=none;
        d=google.com; s=arc-20260327;
        b=cTzpLGo/OkiWODGKMHsdFGB88N99vLcpXr/53wCQ3PR9Vg7iqMIhpj3B00m31xzV4F
         r8UPGr6hLXaql4rWLHkeEvlkmPvgeeIg4hCdjWDUZ1f9HidyNZKhXJYzOLz2u00EQ1Is
         yl6JNkz1jK60+Omd4SNlTr6YOKbJftJ2XKyhJFC2+u2ScTHPC+HYDO82py0vUpKbu27u
         b2tBCJRsgsX65gsbmmYKfKf1K1y5AjOU1XrSWJYLGAarNxkZgJO/Aa+thojbKf+Flz6F
         k+7FLw5dGAqFbc1IUUsWt5wSRqiRFj/7SbHwLmj+fkBqcJ5nr1uAnovACpEByVsSenBX
         JbcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nMJrM/tF69ttf8WBGBCa7VQv8/+JdA/uGCwjAvtD6Ng=;
        fh=CXsxBvZRSBK/FX96Ocjj9qEa9mCUds9BSNIVP3QK3y4=;
        b=iGOf1TryOb3AtSM3OI+g3dhHu19EEgmWbku1bPQr5h9ikrI7h/znHI9oRskbtc7qJk
         f77qDrU8C1sifcnCx1mQ++mU29K1XeLz+YTwQE//c6rPyGKH39/ANAI69vtvlKc2ojvx
         IjLG7wBmBjFN9hLTHnZKfWN5oMh6TKM3JgW2ur/uOK/HaTymM/xOByIMEHdU95aflCyl
         Icj/3iBGjnIk+7m+4cUFtW1mHgsn1ZhNQojbEtsb5pmHv0BsT/MBPChRMX9PxtD9f34j
         4PorpeTqQnMdnAm+pyGehYXtpVr8gSKYTd7Z1kuuwjQNoTqCXycT/CK7xuc3fHDVtw2B
         s4FA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796608276; x=1797213076; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nMJrM/tF69ttf8WBGBCa7VQv8/+JdA/uGCwjAvtD6Ng=;
        b=gGyYXlSQs0fCCVhcVA3qoVGt2f9DirrdZy1TTgWPor43q9F7xNrk8CywRScvRJuWIN
         t+mQJInQMoQzNvafvCUfZWFLhLq9SA2RhMXANCT3Q7/+reOKBBeY8C/D9MwM0tQPDme8
         P06G4+9ozXERJZdTxxeRpN4KoGalIlCpbxVaQBeERcMVo5hjYTNW2ks6+r3Yh+cKImsT
         3XLMZ2wfGlWb/HoJCdkid1vEMZFT/RsXUdsQLaltssC1MZQAKSP8palZ84bCrUfQN8sE
         gaxAatkskGiEL25nXZ6dT6zX3B7Ss9TWrR85R4X0i+WPSg9sroA7QcQOLHi90G6n6VbA
         Ewpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796608276; x=1797213076;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nMJrM/tF69ttf8WBGBCa7VQv8/+JdA/uGCwjAvtD6Ng=;
        b=AOuYeGKVluHGLdF0eTxspMVusHGlDk39mRrxH7IwxtA5WlaV149GvJQIOnsOsxqX4E
         RPk4A0N87C34h6IsnXC7NSaKL0OJsnXMT7x2K4wMRUeSytt69QV7p7UPvLleg++OpaK0
         DAtDkDODcApmLBEnidHrPnn/DJDa2AJkkOne6JHLbF2vkJYrEpCbmO1SbehATZ3ROpv9
         LSUC4s0ajLuHwQBQFlic7ZZqqLkyV008ydylwDMm7G6qcljdgfWOwOzDvlqdZYzjrAl5
         Bbe4f9Hx5NTQj2VfwQchR1M0shgaOR6T2X0GKgMu/kpcSanXbOIvuziVNIEw0CNmm9iA
         DuvQ==
X-Forwarded-Encrypted: i=1; AL+hErEn2MXAF54dlpSVr0Ipr+0YtbeSxnMBb1wzPDBDhTQRH0yoPThv5XbQWu7LJCdzF9rkCy3eEr4yHPmwyMLZQA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEMiPH//OoTifdnHQz+m3Zkaz1Pbp9/lG3e7j9QgiXXgaV46sQD
	3XT+ny97k47X7MZyisWKt6ovgtBXdq1yp0xJvas4R95+korr+DStjll2adkpZL9N9T5fa4wClFR
	UF3JEUTC35A6TWRO9sguAebibQPSUaFo=
X-Gm-Gg: AZFdTZfhfcTpL5Jepk7mNMNheb3MzJgpG5VTHtOkRMyEqikEgV+LQOZfu4DnecLDqK2
	M2KhKo/QWP6QnZB5b3U6zwRMH8fNQz1ufRbLPK5dw3D/qJojql50heZfh9PH8fQoHqjXmsdQZOe
	Yny4VS2lyTPJMWRpvMFjF9IZ0krYaUwWLrGjHZbohBXqMEd6SUUfVT3CDjb3PNHZ+HRtTFbQSWE
	saPPA+C/zflqUWia6aSqTyHEkUcYYt27beZQBGqgDMCZ40lekpMtW2SYgN1+CrHz1nXhqUA1yiu
	tdwhAq7yxJZ7w2zcyXpair+YnK7CAAFz/PELcCcoWIooMTGMhFL/pgCVk1LcKS3IURYlQnyYWYA
	1NaP6RGLDjQX68nRYYLiLBBE2LVfy2qp6lxEOkdQ2BKpjLR+zJcAHTMl+A9obgwkcxVi2QziXq0
	4rC7nikDaM/K5e
X-Received: by 2002:a05:690c:112:b0:8b5:d95:da05 with SMTP id
 00721157ae682-8b5f596eefdmr54566397b3.5.1796608276088; Sun, 06 Dec 2026
 17:51:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207013537.329845-1-ansuelsmth@gmail.com> <20261207013537.329845-8-ansuelsmth@gmail.com>
In-Reply-To: <20261207013537.329845-8-ansuelsmth@gmail.com>
From: Qingfang Deng <dqfext@gmail.com>
Date: Mon, 7 Dec 2026 09:51:03 +0800
X-Gm-Features: Aa3M54qTdo4VX9G1yxyL8SZ5EmtFXzKfR63isrjyw9G35MQfbjo2MR6SjifJZpY
Message-ID: <CALW65ja+=fk1hcEQn3fqdoywNNGJu5etAYzj5cAu30N2FC6+oQ@mail.gmail.com>
Subject: Re: [PATCH net-next v7 7/7] net: phy: mediatek: add calibration logic
 for AN7583
To: Christian Marangi <ansuelsmth@gmail.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	Daniel Golle <daniel@makrotopia.org>, SkyLake Huang <SkyLake.Huang@mediatek.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Joris Vaisvila <joey@tinyisr.com>, 
	Ahmed Naseef <naseefkm@gmail.com>, linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_175118_078801_B0FFABB2 
X-CRM114-Status: GOOD (  14.52  )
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 7, 2026 at 9:36=E2=80=AFAM Christian Marangi <ansuelsmth@gmail.=
com> wrote:
>
> Similar to Airoha AN7581 Switch PHY also the Airoha AN7583 SoC
> requires dedicated calibration and tuneup to make EEE correctly work.
>
> Airoha AN7583 differ from AN7581 by having a dedicated table for
> calibration and additional EEE logic tuneup.
>
> Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
> ---
>  drivers/net/phy/mediatek/airoha-ge-soc.c | 231 ++++++++++++++++++++++-
>  drivers/net/phy/mediatek/mtk.h           |   1 +
>  2 files changed, 229 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/net/phy/mediatek/airoha-ge-soc.c b/drivers/net/phy/m=
ediatek/airoha-ge-soc.c
> index 86d675cf80bd..e50eb2957a17 100644
> --- a/drivers/net/phy/mediatek/airoha-ge-soc.c
> +++ b/drivers/net/phy/mediatek/airoha-ge-soc.c
> @@ -160,6 +160,106 @@ static u8 an7581_zcal_to_r45ohm[64] =3D {
>          52,  50,  48,  46,  44,  42,  40,  39,  36,  35,  32,  32,  30, =
 28,  27,  25
>  };
>
> +/*
> + * 2 chip revision
> + * TXMR or discrete
> + * 2 MDI type
> + * TX AMP test/TX AMP 1G/TX AMP 100M/TX AMP 10M/R50
> + * 4 PHY
> + */
> +static int an7583_tx_amp_compensation_tbl[TRANSFORMER_TYPE_MAX][MDI_TYPE=
_MAX][CALIB_CONST_TYPE_MAX][4] =3D {

Nit: You can constify all the arrays, if they are not modified at runtime.

Kind regards,
Qingfang

