Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7952A606A697
	for <linux-mediatek@archiver.kernel.org>; Tue, 29 Dec 2026 15:37:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i4/W173T;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=krQ+l/o2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j9G9oRns
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=e8cKpegMzgeLuYkAGYQeGaBKuo5jeRzG/kjJ6WS5UEs=; b=i4/W173TKqgIFO
	iQEU/ai/92nRCkB8xw6u4MAzFmpblQ4+1+8lCgT0777g5QAOoRiaPJ/3KP+T1MEXTBnRCdMmwGVag
	GlZSKzrzCjJ1OrnvwpcjCmbqjL259wGghl3i3VMM92fspJO4ZCoAdtxk6QE3ahrLtKMlZwZtF7hDZ
	1mZMyB8sD5lKGdqUwXEION+ndPHEdVFqUqUTgAsW2YZC26zTL0+Gg+R/uu1vW7iiBPx85J8IfK3FU
	+fmqBolix7pqpOpGK/jCgLFXIfOCl7GtPRVr2lCoc1B6mL/PX5S06tDiWl/gAZrdk0ZwNgyWtTSWR
	F76vmkVCPUVd1jBMiOUA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiZGa-00000004Acz-0cRk;
	Tue, 29 Dec 2026 15:37:36 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiZGY-00000004AcN-07CS
	for linux-mediatek@lists.infradead.org;
	Tue, 29 Dec 2026 15:37:35 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTFV6Yj3194730
	for <linux-mediatek@lists.infradead.org>; Tue, 29 Dec 2026 15:37:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	e8cKpegMzgeLuYkAGYQeGaBKuo5jeRzG/kjJ6WS5UEs=; b=krQ+l/o232M5hwHF
	73PQmUeRnIBZzK5vG//vuZb9WQnJbfZFCEwJEDmLEZA892dXCFd+vtwP/byTenij
	6QtCM01WdLZNYs0uUFGJcHrJmIy6QkKhfmD0j5hobnHVpoggrd36QN6R7TFm/gol
	YOKySHr7puihUNtyXVgfy4f/FgvbyvEctQtk4LpzZkzKnU+n/rz34H73g/6DX44V
	EvZd2pBdlns7kZ3lyUrcevrNLHs/+57Ip+1qNXxF1uijXnt1KJtAmpis7aHICaY9
	tgoCOVkmtcX7qRNJF//u/5xdLvmkg8/KdszTKbDqi5yHp/M8KWBPlCaIW3o2xsbC
	9Dstxw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juw3sbaty-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mediatek@lists.infradead.org>; Tue, 29 Dec 2026 15:37:33 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f72c98ec39so62785995ad.1
        for <linux-mediatek@lists.infradead.org>; Tue, 29 Dec 2026 07:37:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798558653; cv=none;
        d=google.com; s=arc-20260327;
        b=pkRhVA70sKb0XpvdjLotoGNeqinYkf868aop6y74Oc8/I2QolvY33E8Qb9bBH+P9bL
         2lRF0O6n7KRge4IttMABy7TdHSJUEe6ZqeRILs00fRfrBffGDtb3IsYI65yZidNrqsP/
         OjzKBE05yvBPTiNI2PDk7G0XkiFI89wAp0IU/2uaMS40k2zDHYkVy84bwle1++20WoW5
         pxk4886itgI0AQlC+PNLswMvYCwU1cLY0+4u9csxHPApJ9imUrFsMskzPQ4JSsFAGY20
         vcpkTVIfDTJYanKKv55SjOeMrqSDy/8afEK7iEoTPtDWo1yhvD9+ETvPPAqbxJlPQdq1
         REUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=e8cKpegMzgeLuYkAGYQeGaBKuo5jeRzG/kjJ6WS5UEs=;
        fh=4G+XIioaX/6UzstZuR0WB58D0LMIrZXSpJN5vy9ktWI=;
        b=dhCgddJNI6QG8Hah46T14IqVk/gWHAbf0FMHqCOnFVX6MZKy4ZV4XVmqXPoAN9Bwqe
         G4wTrpBXzvGY8XypDiipKlOhNt/YBZIDrchridj/TzyrcFnfLV2Koaa15gmKC3c+FgHB
         DLEQCbe16kFCXMsrH+LubZVUJqIOQO4sG/BdoGwwNn+6Im9U5EHfdOEWReDvr3lVqUjH
         A+8IfHJWEDxwPNQwFi7E7QfZTpgS6Zp62Oyaq2+wr4pUS7IEqRM4gUaA/L48FrLeTqJM
         mMpb4SDBqjQyyYme6c6Mj48eVzAJ8xuZPLNL612kLjIk4ex33QJjw34qdMWKHsAXnunD
         LnUA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798558653; x=1799163453; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e8cKpegMzgeLuYkAGYQeGaBKuo5jeRzG/kjJ6WS5UEs=;
        b=j9G9oRnsh+XRs9dq9lxKHE6f3jh/OOl5T6fq6kU8kfSJukQg6CefoOjBZvTFXh/pvw
         VNYhoUZSmzc7u9IZkc8TIpRq9yoHGN4P2TBS3vb55Hve3kRnClbNesQMyFTgzWcrQWh8
         kt5l7xBFU22AcwHZP+fRqyPnCel5MV+bp5BrBnunWjgGMZTVghOR9ve+sxSnDSFbunNV
         wD98pKdWEqtQAXJZ3ErG5rXYaFMeFL6tkMeeSTF81eD0aHdMB4slGVaHjOkolM421f2M
         uu6VEId//w0jILMuNEuN6WTE+FSCRFd2P5KnY8nyA3Hcaz0BdGAt7Thc9hVZm1U2f4B+
         jTYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798558653; x=1799163453;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e8cKpegMzgeLuYkAGYQeGaBKuo5jeRzG/kjJ6WS5UEs=;
        b=bxpFudqTzXfQ1iutmB+XPpOwnPbtVW/2uNhefC3eM4u5wT6xHKx40pXK6HpvkWU8gB
         ZHXq/7m8bbUCuEvd/IUemsQYGP1BgbnxvqFXz1TAyI54qXu57ob60QtQfOVEsE+BpaT6
         oWjQ9eUL402r/QFEp2AMUNhey5YjDffkSFwvIBaVFOGlsxw2tvld/4U/vRqienR38GDj
         p1nss2hrdD2ZEjEbiRSJbkEWnVt5uUNe4g6tK+q9Ktb1slBHdGu2H/NcRZo9ilA+a3At
         s+hCza+Jy+Rzv2un4RTBs3XotMFnr4kDqzz1K60e6jB+8fF0j8guY/xgS9r66+ji1Mxg
         lW/w==
X-Forwarded-Encrypted: i=1; AL+hErFaScPIQRh517sKvpyrF22uzAVaXN6hLU37qaI642fmAdcJjMtgC/At5fHo4Tuq0aoREmWx5EcaldDmMSR18Q==@lists.infradead.org
X-Gm-Message-State: AB4q+uG6NwCi1m3M4R5oG6IiMnMxTCPqx5U0uhctq5YBwJLwF/E7d8si
	ZKTFs7drbxHAVDnfqZFLF5VhTtmqu5iENlE8LkZUYR5fy3/kzOgMKc71hKR5Jzzbli5E6P2a7C0
	YGpIBEqhPzUCxlEoSc6QBrJid/fNDAfAB5iqqdI/9mnpqRdKDKIlP+hWHtdNWVB8u1N8a0idbXO
	INQmLzRtrquwki9GucOFHnlLwgx54hCslEo72SwjWh+RxEu81JYQ==
X-Gm-Gg: AZFdTZc6ORrbwm4OiixYkPgTGj/CSSbat6HgqACTssZg18jvjd0Rhbp3yf9/tMH/1Y+
	mLV8q1lrnXEC+SavL6sm0jAk6mcOiOIupe7nKVd5twAuJlZfl6o1gE9eIbZgUcARB8JTabG+hHq
	5vK7z6pJEYsM0fSwaa+guuhLHKn5oenlmr6WkagyBlojx2PXiOsuxVblvHKuZTGvvr9W7X
X-Received: by 2002:a17:903:178e:b0:2f8:c96:1800 with SMTP id d9443c01a7336-2f80c961b7emr63969355ad.38.1798558652971;
        Tue, 29 Dec 2026 07:37:32 -0800 (PST)
X-Received: by 2002:a17:903:178e:b0:2f8:c96:1800 with SMTP id
 d9443c01a7336-2f80c961b7emr63969115ad.38.1798558652507; Tue, 29 Dec 2026
 07:37:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com> <20261206-clk-sync-state-v4-7-5990a685ecc6@redhat.com>
In-Reply-To: <20261206-clk-sync-state-v4-7-5990a685ecc6@redhat.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 16:37:20 +0100
X-Gm-Features: Aa3M54rUKg1KDZym8WouohKDGoU6Gbw2JJmiyQZ_-kwrG2DC5SCRDC2f0xtd4dw
Message-ID: <CAPx+jO-pULVyQ4ZBEq8pNJ0Qu6eNWma44Q8Js8a5icoi6cyUtg@mail.gmail.com>
Subject: Re: [PATCH v4 7/9] pmdomain: core: use dev_shared_sync_state instead
 of genpd_sync_state
To: Brian Masney <bmasney@redhat.com>
Cc: Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>,
        Georgi Djakov <djakov@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Russell King <linux@armlinux.org.uk>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Sylwester Nawrocki <s.nawrocki@samsung.com>,
        =?UTF-8?B?QXJ0dXIgxZp3aWdvxYQ=?= <a.swigon@samsung.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Peter Griffin <peter.griffin@linaro.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Hans de Goede <johannes.goede@oss.qualcomm.com>,
        Maxime Ripard <mripard@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
        driver-core@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org, linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA2MiBTYWx0ZWRfX3dNLOL5Y4KTb
 I+91nhlLHsm/cET/tl5X5r4f7acEtRuMV/Go11hAVc5OvzMk+W9Ndfz9E03PZkrbfxiEfB2zrN2
 i6WihaAyq/OiWSV8SnbxEPJweH77fok=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA2MiBTYWx0ZWRfXwXmYoebCHvWu
 qldx5qFdcXZbzxrSdZji6FECK5oVEv5qalJGaadtNhC2IwCik+kGDM/ZGAB4I1wGFZZqNwFB8ii
 WRD+im3tIBlWsrDrl/xjJQSJ3MaSYk7b9DenWR8DWcc0kUZSQYIPkIDvsUbeGSnKZqnOGKd81Vf
 rBl2nZKqrg04XopNUsBECH9TqBCkMLsWgCZo1RJBbunLnl7wRgzmkVc2+gEXcI8n3FVmQH0UIz/
 PCljJFhWj0cxYKSw2O6wIrWGi5G5LdPnz+FCYunZ9hHAnW8jIjyW5DceNT0twOsd4upcauIGGwz
 WKwVpMBxBVb+lf7VvZkwuZcLLzpT0mhR6xjrID9ZJ5Tx/wJqVEo0IUKAceWElbqeAB8XjAEHaGM
 bEFTIhieKBpT+H2ORZP+T0AbmJ37dhuMvXA07yseFSG4fQjdUHBgl3QLPb0TOk3R6rF2ZHwbe05
 R3lDh6+2/Yarhw2NtiA==
X-Authority-Analysis: v=2.4 cv=NLVAaE6g c=1 sm=1 tr=0 ts=6b33d3bd cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=20KFwNOVAAAA:8 a=MEap7TFmD-h8dawPTwQA:9
 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: mHpncw7xc7f26bTFTJcJI-_OiYPPwM9f
X-Proofpoint-ORIG-GUID: mHpncw7xc7f26bTFTJcJI-_OiYPPwM9f
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-29_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612290062
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_073734_067154_AB4C5F12 
X-CRM114-Status: GOOD (  21.47  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 7, 2026 at 2:51=E2=80=AFAM Brian Masney <bmasney@redhat.com> wr=
ote:
>
> Set in the core pmdomain framework a sync_state callback of
> dev_shared_sync_state() instead of genpd_sync_state() for all pmdomain
> drivers once all consumers of that device have probed.
>
> dev_shared_sync_state() is used instead of genpd_sync_state() since a
> single device node can be a provider for several kinds of resources at
> once (clocks, interconnects, power domains, ...), but the driver core onl=
y
> allows a single sync_state callback per device. Rather than have each
> framework install its own (mutually exclusive) callback, the clk, icc and
> genpd subsystems all use this one shared callback.
>
> Signed-off-by: Brian Masney <bmasney@redhat.com>

FYI, this looks good to me!

Kind regards
Uffe

> ---
>  drivers/pmdomain/core.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/pmdomain/core.c b/drivers/pmdomain/core.c
> index fb40827895df..737ee89f849b 100644
> --- a/drivers/pmdomain/core.c
> +++ b/drivers/pmdomain/core.c
> @@ -2816,7 +2816,7 @@ int of_genpd_add_provider_simple(struct device_node=
 *np,
>                 genpd->sync_state =3D GENPD_SYNC_STATE_SIMPLE;
>                 device_set_node(&genpd->dev, fwnode);
>         } else {
> -               dev_set_drv_sync_state(dev, genpd_sync_state);
> +               dev_set_drv_sync_state(dev, dev_shared_sync_state);
>         }
>
>         put_device(dev);
> @@ -2890,7 +2890,7 @@ int of_genpd_add_provider_onecell(struct device_nod=
e *np,
>         if (!dev)
>                 sync_state =3D true;
>         else
> -               dev_set_drv_sync_state(dev, genpd_sync_state);
> +               dev_set_drv_sync_state(dev, dev_shared_sync_state);
>
>         put_device(dev);
>
>
> --
> 2.56.1
>

