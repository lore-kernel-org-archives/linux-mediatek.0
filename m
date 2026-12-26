Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5684A606A31A
	for <linux-mediatek@archiver.kernel.org>; Sat, 26 Dec 2026 07:24:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dOaW9M0P;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KQFCjI4m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=I5B9nm5RAmTycMG8gABE35O7FFc9XFCTP+VwQKAuSf4=; b=dOaW9M0Pee8AfE
	W0Cb1nHuQz4NWCUk3vA7e2VcWp2BoCZTZuQ0AzbtzKQppcM2gnbBOEaRp3zvc7eXU50t5PAlVzbri
	FO2xo0bxUfoGMLGvcqijJ/B+0r8GKQPdNCCuGrsZCagMx/h9oE0oU89uxHtwpr7kczm+FvSIFX0bE
	f7iA4KGzaNpaQ5pMfeU7klbG0R1kOhvUH7ajo/ABqRIp2ZfjD//bFhVqfP7kIsLM63/simmGtyrNj
	8fzxjcOmv/aTjTRVqOo5ZQu+piYn7BLmmPMe7Q2jXpzJOYSJjysH/Fzw1+D3oglt0GM3bYiJEmER/
	QC7AOxoSS4Ciij9XZ/6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhM8P-0000000H656-33Zq;
	Sat, 26 Dec 2026 07:24:09 +0000
Received: from mail-qt1-x832.google.com ([2607:f8b0:4864:20::832])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhM8L-0000000H64J-3t8f
	for linux-mediatek@lists.infradead.org;
	Sat, 26 Dec 2026 07:24:08 +0000
Received: by mail-qt1-x832.google.com with SMTP id d75a77b69052e-55f19d45cf4so38653701cf.0
        for <linux-mediatek@lists.infradead.org>; Fri, 25 Dec 2026 23:24:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798269844; cv=none;
        d=google.com; s=arc-20260327;
        b=S/GShkX7vsKw6z9eo+n892OkrCgLvxQVCcrt1FgPr+CKn8rW+jWgpVFcbn+V23F13n
         Bi4+oFEME6GARP2U/vgtnzzqVbHBG5PtxE67v64nzs3tyMno3WMobK6oGnaYKbCQl+wI
         6CbmNS05igYnFGD8JTrE9V61ojMgoeCPfN4edmmZn0IX8XxOiPrMoQxMXHlVRU4D7zhc
         pDAdihdZp1iupDIMzEz26BYAeCvo0Ohz/Ygth3E3cPKZCSQsEEvHLv4wyBWh7xcD84T8
         ydhrBIKjbiABSwcn0P7bwVZ9C+aOxWaavoWdDn517MmCheJrNF8BbPzKGgUQZNWagNbt
         MAsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=I5B9nm5RAmTycMG8gABE35O7FFc9XFCTP+VwQKAuSf4=;
        fh=LrCyAvTMlO6QpS+4Qx4E9gXkMCI00LkaY4kEXOqXGkY=;
        b=nHLLiWKDONsLy2zjsaxn1HR4AJ8tucF/jlBMhElKH7K0GPI7YawnLL6gS6rNwpHls/
         hBEn0tn7//d+RObaBCeVO+LKbRpxOH9kk0lXzv/55+uyt+XTCgFzPt+FKxw0uczF3taI
         eFutJbqi0vsFDs1pEDVPcoX+eQL4BXLEK/qeSheAOWoIvOHM90biQseaECMWO/Dsfhin
         lfcsDkJuXBN3SpnR9QIIdOiyXE5erFPdRfTr4LSssmV+UywD3xUWR7mQ2bd9QzSmjMlr
         rzpc32pWgv/x85LlTGEbTGMRJTA3WJjUN5YbU/SBS8Wnh4PQu/1y5AvfpdbqbxlhqrW5
         mzVA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798269844; x=1798874644; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I5B9nm5RAmTycMG8gABE35O7FFc9XFCTP+VwQKAuSf4=;
        b=KQFCjI4mNxoQY/FD/ZHUv6cKaqS15G4FLIUqGVNA27bMaHUh5D+UVrLs1LINoC9mOC
         9bq/8rVhMQtBah+7V6lHu2OXAeEFc3ye7ii4ReLU/1P9+/M0zWbN5mTdV6k8Z8TMY80I
         gYGv1y5aoSZNw0e4QX2Svaxr/dQlL2I5Njw3FV4KPsn3OwQQcdRLQIMOZLqFSEYL76bE
         NNdWhsXAVgOMABG+7g1ovZ78G/GpSHRNZkK+ikV2Bm+soMClOqnP3xetWG4Tg47RINhZ
         zVa2EwA2wCH87i/ZSeYY5dXZF5sEr4vNR9MsXFbHCcmfVVAqWJhwZLyNK88AvDwSy2/G
         frdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798269844; x=1798874644;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I5B9nm5RAmTycMG8gABE35O7FFc9XFCTP+VwQKAuSf4=;
        b=g6Qo1XWFwNxYJtDGhmo3kQa3S5PeituUEh98Oq+7Ko3N2J31pGLJlcQmO+INW5duEu
         h8/bQij2qek+j4+j4QFL2sVDQb/JueKd/ako/17DmrmUDTXMX+YCb34zI8MGkXquqAwC
         QRqBV1vi+x4G+lZ+kasfHRakHwc//G6Ic3udvGqDpfquS0P3Ax6F8ZpFerpdXUC4bs2M
         tkusrm03eFvV+7dLGOhxFdabUJGnGvtaAJZt6yM2JjteB042E5sMCdgJzaugeM7J4h0A
         eOfixzpPcytl6SO7CnZ5eVstXDSkRcpALaCtxWfx9j40dZ2gVtbcbof9BytcRh2v12aY
         q14g==
X-Forwarded-Encrypted: i=1; AL+hErEWxgkH+PyWDyxtp8/p0JS24b8RVojOOXPAN0vAqfRxaFO6JS6uMm8hiimx0m9nTOJJIy3kdlFRPCj4t5ZR0w==@lists.infradead.org
X-Gm-Message-State: AB4q+uGz70gIGPiZ94+YzK/QoStBB+rfhwwPIKvD2GfqqUtceWoGB7Xh
	hJH+lCK7Xmg1N6TbDAjwQ+nccEtyUU8u6QaHOPlwZHAEap9FsbSxb2+T+f/7V/9uq704EupSJQY
	hF4j8aLhkvQZiVYurhqL8eMncNHnQbH4=
X-Gm-Gg: AZFdTZfs3uE8f/1CnZkaW8BYYPBt4/sIg2ZBB7lEQ5Z9z4VOD2+MJSjT8r+Ua3FJRdL
	DZFLzaSoD1Q3j7GkhQOZqnZEcCKPTPaBVBjHZ+ng9x611Ntsi0cVCMIE3xajPAanMEwuzCTdvXC
	dwp8MQz2imSJMwCR0BJkjfxoENbyYWHrzih1xVmMgMffFKRuY/UfZxETYWgQwLpkScxouebFPHu
	SSsdXmfnyU4P3fS2uL3mSjVLz37sgCKmimP7+1bZMcVvtdiG/Jp/kMWVOnjsxbY12tFZLH2OhL7
	PQKESdFkj6r55MDXLX/vF2zKXJdni2zoIojIQo37+wPCI7eBLltvInyNCFnOyHFHmC7gQ84S9Xv
	K+ZnhwYCkNA9HSL4r64wMfN6MgFGCtPoGtAFx8jnTMfxRof1xy1giveY2BBGpmavDhLkvPv886g
	D6
X-Received: by 2002:a05:622a:648:b0:560:2105:5006 with SMTP id
 d75a77b69052e-5622a081c09mr38075201cf.26.1798269844087; Fri, 25 Dec 2026
 23:24:04 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261223095529.953352-1-akkun11.open@gmail.com>
In-Reply-To: <20261223095529.953352-1-akkun11.open@gmail.com>
From: Akari Tsuyukusa <akkun11.open@gmail.com>
Date: Sat, 26 Dec 2026 16:23:53 +0900
X-Gm-Features: Aa3M54oW9PCAsfXm4RYWj24cH45WGm1VE0QuJ_3j0rD-dFTYghaP4ROH8XhQ_90
Message-ID: <CAKr_iV40R02jCjzfU8JNe9uozKd6c+tJ9EK2RZh3MBsmvhGH_g@mail.gmail.com>
Subject: Re: [PATCH 0/2] watchdog: mediatek: Fix MT7629 TOPRGU resets
To: Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Ryder Lee <ryder.lee@mediatek.com>, Chuanhong Guo <gch981213@gmail.com>, 
	"open list:WATCHDOG DEVICE DRIVERS" <linux-watchdog@vger.kernel.org>, 
	"open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS" <devicetree@vger.kernel.org>, 
	"open list:ARM/Mediatek SoC support" <linux-kernel@vger.kernel.org>, 
	"moderated list:ARM/Mediatek SoC support" <linux-arm-kernel@lists.infradead.org>, 
	"moderated list:ARM/Mediatek SoC support" <linux-mediatek@lists.infradead.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_232406_101175_8B1E23CA 
X-CRM114-Status: UNSURE (   7.51  )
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

On Wed, Dec 23, 2026 at 6:56=E2=80=AFPM Akari Tsuyukusa <akkun11.open@gmail=
.com> wrote:
>
> Patch series [1] added support for the MT7629 TOPRGU reset controller,
> which made it incompatible with the mediatek,mt6589-wdt fallback
> compatible string.

The MT7629 TOPRGU reset lines are a superset of MT6589's.
I withdraw this series because it was due to my misunderstanding.
Sorry for the noise.

Best regards,
Akari

