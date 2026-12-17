Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D432606A31D
	for <linux-mediatek@archiver.kernel.org>; Thu, 17 Dec 2026 09:07:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3G22a9D9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=umXEQQzf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=seHoHlBoz5vmY+eLM3j6R7o9Einf/OUhFKeBO9dG5WA=; b=3G22a9D9gWTXtNPRBXYiJMRn0P
	oC0gDWrImiU0ICrDkr6wGcyqlPJZ7UbUm0Y0Qzq9cVckTQDrnSkotsSLOJviuJwmEVA8rgGm+tsJo
	qYUnlzNb95y1H1Lt8PQdzR9RXGeTAzAi9Ket1Du1P0jb1T7FQM1YORPgIJSiRYcn1FaCFWy1LAD9k
	p8AJx7336axrlUPsU9IOw7HVL2udFzG8hXNcbFvc9ACTyJGcxopU5588vAgUO5Uol1PHoEzMPLWi2
	ma9+AwN/sgZWQAFO1V5PJ4FGfRjoXUwQ6Yh3xJsN6vq6WCcRWfvTPMYElBi3EGl2TC8XBZBwpsm3F
	x98ATuVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7S5-0000000GAL4-496v;
	Thu, 17 Dec 2026 09:07:05 +0000
Received: from mail-ua1-x92f.google.com ([2607:f8b0:4864:20::92f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7S0-0000000GAJA-2dnT
	for linux-mediatek@lists.infradead.org;
	Thu, 17 Dec 2026 09:07:04 +0000
Received: by mail-ua1-x92f.google.com with SMTP id a1e0cc1a2514c-99e0b1ee864so144325241.1
        for <linux-mediatek@lists.infradead.org>; Thu, 17 Dec 2026 01:07:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797498419; cv=none;
        d=google.com; s=arc-20260327;
        b=Tb1j3/DSrnTNYgejpBrO2or/uPtMJ2E1DLXTKODYqqr4Gv09bBGd7EviZyWeUame9D
         ZDA25TDN3z7i/5Yu4N01XRiTvakZSmOejkcCMjwIbFCLad7xgmN7fmOvYgINQlCVhy67
         YEmJbxkd+jQzeol5VvnEbWZOvZyM5gBD7sLrS0PLyllf/nUkC6a7di7OT8iiGZs5IMdW
         cJT2OofCn01uaDscRBtXwmsZMgIzb9UjmRqx/gfQfoqnVvD28qTecttxzUiPnIF5za4n
         +J+zjPNdPN3t3MBj67C3fLv9FShL/xyP//ccow/lzfHwZgCjiJRHGwOlcTUmsvceB50w
         1Nog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=seHoHlBoz5vmY+eLM3j6R7o9Einf/OUhFKeBO9dG5WA=;
        fh=2Woc9nfJUV2KWBgTKk/8vkptmeAcl9FRpx9LJs65M0Q=;
        b=m4KzuAlCsv/nZCw2PObKsUQPDTotsZ+GpjwcC5xy4bF9X3rRNEwmAReYq4xRDW5SBG
         qX+LPENZmldTh36zXayWuxvvf5d1JwJs04J/X9W0BlpE/oLrvzVUbaDO7gojcH+bLXbn
         dejl+99gXXiTsVGWFIhjMFH7Dbmi36jQ0XuTWBfuZhAo9QJh0bvtBI3+koeADKWAXWke
         mkFc7WV1FVJnL02Z+tgk51swOcAQ+TsRVFosb18PRLiubKw8xyPT1tkhQK3HN19r/ntM
         KWJiU69GYIqUK9K8pfMaPeNlKwVSG3+53916B39AlkLh0Ea1gVGwSM5MfDGHwhhFKqDk
         E+Bg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797498419; x=1798103219; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=seHoHlBoz5vmY+eLM3j6R7o9Einf/OUhFKeBO9dG5WA=;
        b=umXEQQzfMQ/C+EDX7y3SoETqlmGYkGYW2XTgNxaAq+ZET+VPkonmeZrQuJpF7Qa9r5
         HbKSLwiFbbhPqXGCsqkM+xgIk06iqvayhTI6b+zqqdGaFcnsYIcRCrymOoiWbC9Y4TeD
         ZOasRC+/dsuKFQSi2t5dk+JQU0arU6+RYunjYiuRbxrMURasISgbru9IQwXYHZZ1mzdu
         CPml51nm7UR0zUlKkfdE1spTKSB0uubKzXCwUwasv8lhYuiNBpR0arFqPsFewcALgeVn
         xwDnHilmPN8UBm9iJG+tJfh0abzXMP0AtoCZQontugERsbBFVwSG/r53M5iE1w77HoPG
         I4ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498419; x=1798103219;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=seHoHlBoz5vmY+eLM3j6R7o9Einf/OUhFKeBO9dG5WA=;
        b=iVxId9gKgyMp0m1ssQ39sk0SG/nEmHrIcLflZjWznu9kpUQSIod/S8WP27CvTQD26m
         OeWCodS+DWan5dNTWNZ4P8jwbZ4zosgpn4Psi3QYagrk+yrLUcSgYm25ZzPjuZqScCAf
         HQVO/aGC4ojJNv4IUHbEMy9Ex7s/W3R1Y7M3Pc+i4UfxtEfGcq/hjCqEaTqVF5KIV6Bx
         r5bcKFWk63K3kVcipDeA4JKh+x/qRxx4FTyNgkl1a8coarAgSZ1fnxfjrB8Ed92ZMjVR
         ZdugH+HEvq7OcxxXQHpWBKBkMTQCc63CRkyBjXLaLK7U2gRJ4ozfVpGxmU1ip1mD7B6n
         jmqg==
X-Forwarded-Encrypted: i=1; AL+hErGXtfYgObbH6dcrPx247hJ8CC8IZvp7QeLOMqe34L8NXgEAaNFUL3xFM8WGr2n7UeHTD+DoRElbt1/Q5bg3Og==@lists.infradead.org
X-Gm-Message-State: AB4q+uF2Qin7a+0iHKGBSwKhqgVagJmeH0jj/PDRMS39Jqcbz7sN7rMx
	kA6HHwqA8QSrjdK1m5kUxAKC7qU7+oOoD/n6qF3XK0RDHjPDfF+MJNw1O+ybk2IxkO/c3+cSj2u
	+Sa8yJiN7+1Lu27rS2DoQl+yIopXfhdg=
X-Gm-Gg: AZFdTZfieH7Zu3Sn5u3MNQNr+C3nasWx6kRoS1+zAmL9yM/ru256rE0B5ruKLDRVQML
	gkOMC9LavSk49Xq2uqtDe12IxWDJx20Y61ivG3MqsPlyqxkvfM9VYGuDTX2mzv0voqUYovLXTIY
	LONiXchgUxttcX3jSQ4zEYWzqdUVdoqWKs+XydZDDxp5vBEqs/SQ/a49+Ez0NPnGuBZxvJrMaRy
	n9i5otOMEIPvQxlDZSt/aks7IOFe5vdDXqpqK7775KodThpXQh0k4W/tV7c+bl47DXzFpP0c5qh
	SzGlTAN9Bw+vZpYiBEgMyxMrMVD+7pcl7h74ewBIFIJxzKKmOtkbfQ7/IQunG6V4vaulLeUN8hh
	VC5oh0nZ6B0cU0mZwBx7bbsConfi+L9GEsHdbW7os7v7mICV+LYpaNbModLWhX4HzPZWQA8uugH
	ILhWPsmk8lf5bHR4TyxwwikkSooA3OPGpPQg2zg9dUhi5LwwqvB02ym7+WzBH3FrfzoWKa1NwmN
	2aH/viHUIvmy5Y8cTik7SZNW1sAt78bYGAxD2koJd96w52n9Dl/
X-Received: by 2002:a05:6122:ec6:b0:5f0:145a:1b5d with SMTP id
 71dfb90a1353d-5f1bfb7ff9cmr282994e0c.8.1797498419401; Thu, 17 Dec 2026
 01:06:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
 <ayJPtwzHK0gRStfQ@ashevche-desk.local> <2026121609-stinging-audio-9594@gregkh>
 <CADvTj4qF8Wm-jCm6NQE5S_Kj2NrCja7Buik7o5_5AM2U2cwdFQ@mail.gmail.com>
 <2026121630-duct-subduing-f71a@gregkh> <CADvTj4psoN-jM0nW__A24TAQh71+m+=Kzy_mVUPUb3bSgM5ZmQ@mail.gmail.com>
 <CAC=S1niTm833gO1aq84Orf7fv2z9-EN1q12=i+EdShNe_6bemA@mail.gmail.com>
 <CADvTj4oYyH2kHOKiDNFtNBL_fmWDo8rgNy+YBH3a61YugSrpqg@mail.gmail.com> <2026121720-blitz-tipoff-3424@gregkh>
In-Reply-To: <2026121720-blitz-tipoff-3424@gregkh>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 02:06:48 -0700
X-Gm-Features: Aa3M54pnlQuRTpFObbtB6gahHjPFi6aaKkwO3GxHO-c58XB0_LehhZtJmXS3EGs
Message-ID: <CADvTj4p5+dZs77-145BczZiqF+Wx1_2omsn_mPC-wMeGFncFWg@mail.gmail.com>
Subject: Re: [PATCH v2 00/16] serial: 8250: fix port reuse, runtime PM and DMA handling
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_010700_677544_5267F5FE 
X-CRM114-Status: GOOD (  14.54  )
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
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>, Tony Lindgren <tony@atomide.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Jisheng Zhang <jszhang@kernel.org>, Miquel Raynal <miquel.raynal@bootlin.com>, Jiri Slaby <jirislaby@kernel.org>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Leo Yu-Chi Liang <leo.liang@sifive.com>, Raul E Rangel <rrangel@chromium.org>, linux-serial@vger.kernel.org, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, linux-mediatek@lists.infradead.org, Matthias Brugger <matthias.bgg@gmail.com>, Ferry Toth <ftoth@exalondelft.nl>, linux-arm-kernel@lists.infradead.org, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, John Keeping <jkeeping@inmusicbrands.com>, linux-kernel@vger.kernel.org, stable@vger.kernel.org, "Matwey V. Kornilov" <matwey@sai.msu.ru>, Vinod Koul <vkoul@kernel.org>, "Chuah, Kim Tatt" <kim.tatt.chuah@intel.com>, Crescent Hsieh <crescentcy.hsieh@moxa.com>
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 1:50=E2=80=AFAM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> On Thu, Dec 17, 2026 at 01:37:22AM -0700, James Hilliard wrote:
> > I'm just really confused why isolating independent fixes isn't the easi=
est
> > to review for maintainers. It kind of sounds to me like there's a patch
> > management tooling limitation for some maintainers that I'm maybe not
> > aware of that makes handling isolated patches more difficult?
>
> The "limitation" is you throwing tens of patches at reviewers without
> giving anyone a chance to actually review them.  And not helping out in
> reducing the load of the other patches being sent us.  Again, slow down,
> there is no rush here, we are all overworked and this constant churn
> just makes it worse.

I'm just confused why you want some of the independent patches put
in a series since doing that creates a lot more churn which I was trying
to minimize.

>
> greg k-h

