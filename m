Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FF05606A321
	for <linux-mediatek@archiver.kernel.org>; Sat, 26 Dec 2026 14:03:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R/LUpTbY;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CLWgeAop
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PccpRp/TtyjeSrjVbZ+Ox3Jz+zE2lofJ7IGfzkM2pYg=; b=R/LUpTbYt35770BLVBDOzgtMP8
	OY6aFBhfrtgq3gagQsQ5PxrecyLTDapqrxPlbLcymsQEaFY70NZCev894OXrhJjSOEoanDuh3qnyd
	I9/bK6NH0CehaSRs4R92+W58zzcWYzA2Y6QIVy3p2zz1ytAJRGvn3AeQSBipowsFqyHkN7QoWlSKz
	c5sHx+KepdaZy4sSE0W5c10+bpI21/iVxuNzfm+UZjoh+uIZ4IfjODSruzpV0/7xDyb/d9EtdhETh
	/E4YsEOWNkB6YOJwcMTP4raYyZNKVDyejP4mV9TEfSy39lWpw8cELR+z1PHPJYny1sUrdYNg279Ny
	SB/8xT5w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhSMQ-0000000HV6A-31GV;
	Sat, 26 Dec 2026 14:03:02 +0000
Received: from mail-qt1-x82b.google.com ([2607:f8b0:4864:20::82b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhSMM-0000000HV5N-2If0
	for linux-mediatek@lists.infradead.org;
	Sat, 26 Dec 2026 14:03:00 +0000
Received: by mail-qt1-x82b.google.com with SMTP id d75a77b69052e-56075a8ef5cso41678381cf.2
        for <linux-mediatek@lists.infradead.org>; Sat, 26 Dec 2026 06:02:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798293777; cv=none;
        d=google.com; s=arc-20260327;
        b=YGtqKjX/ro6KBcKuCuKkEw+tnoUcis/+pVVkxK7oh7mT6uP56vvzPpUqp/O0zpCYdJ
         9J9Olxeb2R2wX2StzT+W3eXVdaY8Z5uYEozmnSLojAC2xfBSxAEqXx1UDLv2krXJeTjA
         UlRDgoBkCUE8zihQ4f1LevgC567pnzquVzxiEZarclOU6Ydkvevof7oDBrWLAm1Tmzyt
         P7hn28woVQ1Q1niCp/10s4JUVoyY0W/jC4V0GGz55CGIribJmUmFqRTAGjSl5PCkKFZT
         kULuNP9al1x/uWjFxDXAD0j5H03hYI14ZeXy2RLZaYu8o+DWuY7GiWf/VWKzZJQgSLmE
         oT3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=PccpRp/TtyjeSrjVbZ+Ox3Jz+zE2lofJ7IGfzkM2pYg=;
        fh=64JN/B0D5ea1cPLWP57o2Ns25pzZueokYvZ4FZxvfkY=;
        b=aMg5g0f8EPUq9YkoU0G+zOszEomacL8bijT5wpk9J5Y/i+pAhiFauSU2Ipf1PZHCdD
         iPOoM+8SvWzBs9+DCpsA3BRzLyGsM/t34va8Gv1dty7yJbyWuyLN5U0lBwKrOPqBgmgQ
         dm3NQS/RqZdSlXJUkASj8/OMehuTmNwxYzz6dgMpc8WrEhSgVY3nTifBFpKq0AHvjStT
         QSSxVs1UGm8WzUlMoawI+bnDz+Ul2PAqJKKnH7Olii0qIHx2iy9uMe56LNDTx2PM+Px1
         GG9G2ttRzv5H8F6uSci0QS6+EPXGZo/d4vL/x9rDefPP37wDho/mz9ekkD4gGLH92qqi
         RUCA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798293777; x=1798898577; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PccpRp/TtyjeSrjVbZ+Ox3Jz+zE2lofJ7IGfzkM2pYg=;
        b=CLWgeAopl7CzNP+PQcxAcIPJuR+b3+8ejiqrfu68AzgwhCQqWdY3oO0Tb2Sd33BII0
         nxOIe0HQS+jpZ04Kj8vo6ow3ViV4aVTaS1cr8TbDvfXNAAnHBOHhZ4gi+zwtajUxz2cY
         whZMh2hFgpvaz9zWU2epRT2n3FJ/XGOGevIiph/JCPM1U5w0UtFuSiuyeBej8ZaSWAE5
         2RYD0Jsun3b6WAZxFIyO042gGujY1Bcmnm2GhN1yGEXaghrh5PKdSyIaG25PmFC5xiDg
         Vwc3ZoQxQgfAS4gePGKpwLYxwTsYbuB0ZzjKXRxfvuIjC1B9GqNs6IjLsrMyulWr1uWC
         tS0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798293777; x=1798898577;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PccpRp/TtyjeSrjVbZ+Ox3Jz+zE2lofJ7IGfzkM2pYg=;
        b=mxK4Dush3Srlh4WhxCu2XV6FNV09hG6NWT81vf12u3HFSam/PxAm6FiqKxe8GO5TrX
         IaY7Ai40MOzqF/KlW7y5Wa4ZSypwRyh1stsBr1wYI/dzSkRgc7Ugjynx9THk7Jh9UR5f
         79TA5TPZfnIQdHiOzKQuI0pYtR7LSWtpmDbAKsundiWLSWvMWzO1zAKlDwDZGu8TFiHW
         +qTmxQCRWPOoEnptwrht5tbixlsFwXXOTdsW2RaKGBIhoXmYY82UszLDQeKtEtk73892
         xKQCKlqaLdLWyNlcN8rsntwHYcoQRwpdpnX/Y4bTp46eHoeMD2bKNBfT0McJ4k52uKnM
         kmgg==
X-Forwarded-Encrypted: i=1; AL+hErGb/1q5P2SQFBZFHcKn/pWj+IBRtQ4bWSZIbQwyd2VWu9iOif1VMg3JHh9sTdl0mvjFA23JR23Hmlb5g3bmgA==@lists.infradead.org
X-Gm-Message-State: AB4q+uGX+CFklmieN5t4hjPF+0k71znrUtBlgG8QTPoPpMRZgkQr3Jm+
	W22Mdg9spCCmdAv6gUWWvQmN8QPmaqBgmd+8AA9llW8EZQ4A89bQUSZoY2OJrD1oHasKQdVBiyP
	ZvphvhkJIcH5+G9ONDye/yX5Q1DBaQEY=
X-Gm-Gg: AZFdTZc7qSGAZ2PP/0UtQrnp8IWfOu+PpqIf7X9u6LLnLFAzQQ/CRBtLtCmOvE5GEFA
	FrzPbDG58aRErHxxCGaBT0gIPUdr4sgC7Z5S0mjO9baU4Yd+xbpmMOJkkF0u8nCUezRAjVOfyK3
	WZX9/aqb4tX2gz++UYME28Yq37MMzs3UHfXoKIkp1mEvpfxgCqFS+wJ3mgBpX9XXTTa2A61RB2n
	Roy0utoDUaM4QhQCwuoIlZ3s09ikDwdbXaCi6wsy/ve55zNAOM3drIHG+dGCM+35U7NnzvBzq+y
	2N2YcmPzSyqBiiD2npeIn5DU2Jzs/BDw2CMuP28s7jTbEy0CWg3LT6pGoWMP5/IhCJhigVYD/VL
	bE1g71sQTDfD1gAgnAxOcmiP/BgwK3lQ75HHIGjJE/x2NmZwe3ZMEyszgRjIvzq8BWqjap9TUcK
	U=
X-Received: by 2002:a05:622a:8c1b:b0:560:94ee:96e0 with SMTP id
 d75a77b69052e-56094eeab54mr245806101cf.75.1798293776958; Sat, 26 Dec 2026
 06:02:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260716171733.300885-1-akkun11.open@gmail.com>
 <20260716171733.300885-2-akkun11.open@gmail.com> <4fa4fb82-2118-4ddf-9b8c-510b58835b5f@collabora.com>
In-Reply-To: <4fa4fb82-2118-4ddf-9b8c-510b58835b5f@collabora.com>
From: Akari Tsuyukusa <akkun11.open@gmail.com>
Date: Sat, 26 Dec 2026 23:02:46 +0900
X-Gm-Features: Aa3M54o86pKbdKNvxs6lfbalsLbbDWzT39tteLjyuQYrGudTYHxIPDrRP1Lwos8
Message-ID: <CAKr_iV4Gqb2zqh-Dr3RuAWwbWGvahONu5SfwycOc=5vwdLA6fQ@mail.gmail.com>
Subject: Re: [PATCH 1/3] dt-bindings: soc: mediatek: pwrap: Add compatible for
 MT6589 SoC
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Sen Chu <sen.chu@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
	Macpaul Lin <macpaul.lin@mediatek.com>, Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, Flora Fu <flora.fu@mediatek.com>, 
	Alexandre Mergnat <amergnat@baylibre.com>, 
	"open list:MEDIATEK BOARD LEVEL SHUTDOWN DRIVERS" <linux-pm@vger.kernel.org>, 
	"open list:MULTIFUNCTION DEVICES (MFD)" <mfd@lists.linux.dev>, 
	"open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS" <devicetree@vger.kernel.org>, 
	"open list:ARM/Mediatek SoC support" <linux-kernel@vger.kernel.org>, 
	"moderated list:ARM/Mediatek SoC support" <linux-arm-kernel@lists.infradead.org>, 
	"moderated list:ARM/Mediatek SoC support" <linux-mediatek@lists.infradead.org>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_060258_991643_ADED0DA3 
X-CRM114-Status: GOOD (  15.47  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Angelo,

Sorry for the late reply...
I'm currently working on v2 of this series.

> > @@ -19,8 +19,8 @@ description:
> >
> >     IP Pairing
> >
> > -  On MT8135 the pins of some SoC internal peripherals can be on the PMIC.
> > -  The signals of these pins are routed over the SPI bus using the pwrap
> > +  On MT6589 and MT8135, the pins of some SoC internal peripherals can be on the
>
> Soon, this will become
>
> "On MT6589, MT8135, MT1234, MT3456, MT...." :-)
>
> So, perhaps, it's a better idea if we say:
>
> "In some SoCs, some of the internal peripherals may be accessible only
> through the PMIC.
> The signals of these pins are routed (blahblah)"

As far as I've researched, only MT6589 and MT8135 support this feature,
and since they are quite old, it's unlikely to be added to future SoCs.

Since the list won't grow, do we still need to change it?
Or is your point to improve the overall description of this section
while adding support for the new SoC?

Best regards,
Akari

