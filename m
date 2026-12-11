Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4A25606A31A
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 15:28:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xt6oBh2+;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NhaYkisf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E3mHcio7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zjn2recrM7QjqJjS96XqV7tYKbIE59OrfG6NqzUGZMI=; b=xt6oBh2+2OjPCV
	9EGaxMteMU0dxAIXTHxtLsC3ge02QIpn/ShAPAG/mFTT1l8yOUGf3MPkR4Vi0NA3lRDUE/FR5C8A2
	MxfzxzpSv9MC6SqmXKN9ucRir8/53BoJOfS7yupjEWs4yetmdKPa5x4mTMYTdwO+6iPLc3ehMlMph
	CLG14qmUJolrvLGEM6frqzZW7+vb4xAcuHEwLSdbRppLb7Nq18SN3RVM/h/vKaZ8oUVdIzx4i89cg
	NSxIz2J9AwgMa2kH0szn6ov3/oCsfHWwnpQrcXcNb/YJl6GtaJfYtWW0Ivq/QFc8wZGFcgXJKdsS5
	wtXqFibFexehmTXG8TNQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2Xt-000000019m4-2lGV;
	Fri, 11 Dec 2026 15:28:29 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2Xf-000000019eC-3Riu
	for linux-mediatek@lists.infradead.org;
	Fri, 11 Dec 2026 15:28:19 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEwL271724602
	for <linux-mediatek@lists.infradead.org>; Fri, 11 Dec 2026 15:28:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zjn2recrM7QjqJjS96XqV7tYKbIE59OrfG6NqzUGZMI=; b=NhaYkisfzeozA8Hu
	SN3unmoJxicj2orAGU1IYH4FZhvl5oWSXMgGq4/nbpv7SGIieamsTslGBgQApfIa
	ZAlMH7NzZkJBptW7gYuP5Y9MugfeXuNqBb5MkGFz8gxT5T4+yjKfuYTcS3gnP1bC
	niolimUpYsSz9zw6kkCZEYxsxo+yQBdSMmfluNYj2i3JEO1Tm3HzdFMfBixG8ixQ
	cpbNPWhBW3qA/7So1qFxsHVErE1Q+tM9dCQYzkF7poGuVYO4h3DAM+YJkfpHfHj3
	DcBfAXwk6M0NoJNY7dpCpiK87kCWFFTYI734x3HoNGjocxVI/9t2C+Y9Bdhg2cvl
	84f9kA==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpb00s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mediatek@lists.infradead.org>; Fri, 11 Dec 2026 15:28:13 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7cc01d48a1bso492569137.1
        for <linux-mediatek@lists.infradead.org>; Fri, 11 Dec 2026 07:28:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797002892; cv=none;
        d=google.com; s=arc-20260327;
        b=WpTCBg4taIgeXe02vYuJqL0nAieVxVdtQbiDlcBhau5vtJlT1ReyFHv+6mwlvB+hkB
         vEphGZCV/OWr8bFWV/jJGa1rdlieGBXbjvScVp9jlQqbaTth0lUgf2wOG6RA1j1uQZtc
         OsMSVFjewdlfh9WEw8kzF++VMWAPe+jt+BKnQWKgWkhVF+X2Ge1qfubqnaCx7okDhWgh
         8wkiMh3kB2021nnPVHtyX/PGiV/EBvEBJJJbZ1ezHXnKa/VGPPTD1KLTn8Jsla5WIeH+
         7OV30CSC/tUE/PpVVyP0ziJVznnxiZeGGOoC+Lpz9NwoU8qTLwM73ApsbUtmVUNuETEM
         By9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zjn2recrM7QjqJjS96XqV7tYKbIE59OrfG6NqzUGZMI=;
        fh=jr08TqpJiYhjCuoSHHcYtCjgoDGqdN0V01FQiOyNXBE=;
        b=AFVKf/dYzOI1z+dgP2ahZy1ZeyKiJHuLmNejx3fcaOm9py6a7jLiYqcTIdd4r5MdhT
         a0y5dY9mltWfirkwZ0ZLupDJI0S1SwGctuLd4PF6PdExFDiGCYUfRwcI0HeF1URn4ELH
         g5Owpr3F+lxqhCY+k6BJEXl4YUbQ9HNZkS5z0r6tl0SxmYxdMV2ezPA3JW+dHrqKoqOP
         9C4f3J1shs+NKSGKZwwSBMjbxmz1F3Vuf1e6lsfTeLAXrtD7nhZYnjx0jXSX36st/F3X
         5aRwSn+AvZYXdlEuQ2xF7WROM8gCzy1YT5aZRohAikI51J4FQo0RbPmm9s1ViNwOciN9
         UY/w==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797002892; x=1797607692; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zjn2recrM7QjqJjS96XqV7tYKbIE59OrfG6NqzUGZMI=;
        b=E3mHcio71UmnydgYMJs7rOuLMgckzWS+GfruVl82XR819u/0FguumT874JysLj+UM0
         t0StBBV/1NtB7ALDWLExbzlkpbzXTq8I2ogWBoKg8NVIjjuecvfpVO4e2vv0r7HcoB07
         ZHgZLdjz/53597er+o1MDVMiihn5XC5TEAHEdAGR7Qi51+Zr/HRUtEoiBdgXLEbLiGjT
         DAIv2XERYQw3Pm+gycg4fUNui2ymT3xr/9z93wDdOCoe6s0mbtzxmYtKFSJIaxEnKrn/
         2KDJjEUeOu2pJyzECeyYmquA+X8SsAf7SO7K+xbnGNVsTuUAVayqVCBSDeM0gvaqzcco
         s50w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002892; x=1797607692;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zjn2recrM7QjqJjS96XqV7tYKbIE59OrfG6NqzUGZMI=;
        b=I/6iRPbq3hCLnsEvy/QYlVS4AhMf7rXiOY3Rsdm5msQySXIqppZcphOLebzms7G6aq
         zD9zuHAGVWugu6Z1DSXMIK+x8p5+woOEVo64Kajw6IqlxL1Pj/sdvVEzd+LxSRilL09m
         Vu2zHhTgOpw1PpD5RNE4AiNGAoPgiuDMxayEwBtCmMYW5E3ceCc4trQt/wDCP7vWW3H4
         aPf0hGzCkUda1GaJN7o0zXhN1hRdPyloc/HmUX1a4tWQUNVIUutqewRq2BGrW7gItHFS
         ezbabwWv/+zxIiOupxyqFEjnjL4cB9KuJNuBtokCsQBrYr8cwA8hbEt/WmwDpGmnlpNl
         08DQ==
X-Forwarded-Encrypted: i=1; AL+hErGK5lROmbFXGb0g197eso7xHWm1jyku4vx02noJXI8CRDUrKRSRNUZ/uTgvrbaixMm/KKzZ82YfJszTEm+zkQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGEZbx1M5Mq6fWaAWZ6ccYqUqC0+l1FMwLhrVIub5k8VrDKA7Qb
	S//7OplQgPfsWwTIILng46ZIeTSkO9FVdisLoZ7IMJdTMuuEmEiwxcNR5h1tw02CHWRr+NONWtx
	4XKS+bnk40djVB6+C7wHgOV2yOHe+eYVa4s7ZXtAXzYGIh1Xn1q79u3JZCVU0+/Gy6jWEf5vRUx
	47U2U95VzgWtUeHTR8eMUl6O+zI9QgJrT0iDcrY9robDMb3X3dZQ==
X-Gm-Gg: AZFdTZeDcDQtAPdr/CJ/38uOxQ2cexN1pc+Cw7KGJ3+7Rt2ba2Y89l0ONntWTkj8YFY
	kTcYjAkGsSeJC5nvfHIpDFYseF7+SbUzka8Ow4Nm3MKWSBtgmNfrdnMnTEb9qVTDc3kl5mFa1Mx
	gz8njkQkrGQ6b/gEdKkeRkpHH3Mn29OcAY92vi74FvtI2H3+p9fWtC3wJa7nh6P4JQBK3S
X-Received: by 2002:a05:6102:943:b0:7db:14ec:f6f3 with SMTP id ada2fe7eead31-7db77cd686fmr1311177137.19.1797002892272;
        Fri, 11 Dec 2026 07:28:12 -0800 (PST)
X-Received: by 2002:a05:6102:943:b0:7db:14ec:f6f3 with SMTP id
 ada2fe7eead31-7db77cd686fmr1311150137.19.1797002891747; Fri, 11 Dec 2026
 07:28:11 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203-mt8196-net-pmdomain-v1-0-5a2afa7a2486@collabora.com>
In-Reply-To: <20261203-mt8196-net-pmdomain-v1-0-5a2afa7a2486@collabora.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:27:56 +0100
X-Gm-Features: Aa3M54rU9voWVRueHWhllGub2vdE7fzGEoxUUy7POY8KH9oJ-Smfcnna0RI7ye8
Message-ID: <CAPx+jO8=DHkrvJ=k=7K3tGYHkZdBye8p4u8ENs530Rzp7KuD9w@mail.gmail.com>
Subject: Re: [PATCH 0/2] pmdomain: mediatek: Add support for MT8196 Ethernet domains
To: Arnaud Ferraris <arnaud.ferraris@collabora.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Ulf Hansson <ulfh@kernel.org>, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org, linux-pm@vger.kernel.org,
        kernel@collabora.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfX5sJrmo6pTUHp
 3a4I+RMoROZhQVGnQAk3OVbGmApH9CLjTwTTcZN+6lj/Qx7rN4BjK8XzkNfjxaxMZ2kTB7aOZXf
 KfZHRxOXikS1uKOHCPz2A1B5tASeKBU=
X-Proofpoint-GUID: _cQq6oM3T1qtRXfWDoT7IuisyioqnXT1
X-Proofpoint-ORIG-GUID: _cQq6oM3T1qtRXfWDoT7IuisyioqnXT1
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1c168d cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=QX4gbG5DAAAA:8 a=eerWtSv1X-ZjWBu8iXQA:9
 a=QEXdDO2ut3YA:10 a=ODZdjJIeia2B_SHc_B0f:22 a=AbAUZ8qAyYyZVLSsDulk:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfX4EA5zbHl54as
 XM4vKhTz/rQ79bjpxTBjRA0gdfr/fUjYbHaWxVvV1TTZxUshIICkz15dHkpezhE/a+RtAuCvLlG
 bcATnAZNREOzdZZS7HEPxRzS4URnVWxPrRkwcALealmFEKHQ9+lH+XOKEFDliy32S5wGbKE4QMv
 QrEu6dYhu+5dGYUVaG3OvOujT6uqZ+d09SrLGFA2FX+G2g5NqF+oH7lN7rACDDn9acgYnb5PW+E
 kcEogCuGegxP/PCKY+p21iipRuqZjacK3nZ5HlKIwfuXr6qWBS7JjXweFPVaUdK4afA6xbYZzLq
 b4sNY23J//FH2qVbZomdk3QjMH66JJ1T5f6CGQu3rEbUGjdZDsIHeRCfrjaga+dPreOu9sXftia
 GPf9265PQ/tHOmGm6goyThnjsZZg9xu2BqaQRfJUT9+zy6sjJ66LO3O1cw0RpIZwi8xYy0B8hlt
 QGqEvTSzG1rRkpCRNlA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110061
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_072816_328589_D08F9B7A 
X-CRM114-Status: GOOD (  14.26  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 3:37=E2=80=AFPM Arnaud Ferraris
<arnaud.ferraris@collabora.com> wrote:
>
> Add support for the Ethernet-related power domains of the MT8196 SoC.
> Those control the Ethernet MAC and both HSGMII PHY IPs.
>
> Signed-off-by: Arnaud Ferraris <arnaud.ferraris@collabora.com>
> ---
> Arnaud Ferraris (2):
>       dt-bindings: power: Add IDs for MediaTek MT8196 Ethernet domains
>       pmdomain: mediatek: Add support for MT8196 Ethernet domains
>
>  drivers/pmdomain/mediatek/mt8196-pm-domains.h     | 58 +++++++++++++++++=
++++++
>  include/dt-bindings/power/mediatek,mt8196-power.h |  3 ++
>  2 files changed, 61 insertions(+)
> ---
> base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
> change-id: 20261203-mt8196-net-pmdomain-acd08dabce15
>
> Best regards,
> --
> Arnaud Ferraris <arnaud.ferraris@collabora.com>
>

Applied for next, thanks!

Kind regards
Uffe

