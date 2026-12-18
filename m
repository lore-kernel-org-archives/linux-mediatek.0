Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82C44606A33F
	for <linux-mediatek@archiver.kernel.org>; Fri, 18 Dec 2026 16:00:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0t8fhqR3;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OtqllZ28;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YzHCHi+5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FQkwr+nza0yN1JlOMk5zBNEHDcLzFFO8+kbwtGFkOx8=; b=0t8fhqR38xsBcF
	z22/xIGT8rgg9fAbCFPXr6yeOuuZxQsb8ZggiG2yJK9tKox0q6nSYdS3H5aUm90Dwh07uvHCi3WBa
	xXiqzatMHDfUnLbLhRsEQdgUB08JF/ME9Hc2jacBLdSt62QwM2CUk7P81DLwwi3UGQYNBEF/PA3z7
	+MJZ0wzLXmFHowpj2gUaOZF5ToY1c2e/iJk/vVPaNTqruDNpTSw/oeB5Hwi7hy6S/UGlOGv5pZVJO
	+VtTiVDTTLKDGhRkwUF5gt22vFQng6rClSZeJvq1wXmr7wPFZbNACjVxxfUVYNxAXW1a3daLSaSpT
	LZ5d+ReYLzQwSZOcVDQw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeaNi-000000031g6-13v6;
	Fri, 18 Dec 2026 16:00:30 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeaNf-000000031fi-0Kjp
	for linux-mediatek@lists.infradead.org;
	Fri, 18 Dec 2026 16:00:29 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIFtmJR1053220
	for <linux-mediatek@lists.infradead.org>; Fri, 18 Dec 2026 16:00:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FQkwr+nza0yN1JlOMk5zBNEHDcLzFFO8+kbwtGFkOx8=; b=OtqllZ28QEB2j60T
	cgzgxxGz05auzQa1HF0OkBkVXS5Y3/BWq+WEOVAXw5xWyOzx9hihqOVumP6kHLCd
	Y+EUo91UYWFg7fc18Dy+NDIMsn6GN+o3g1UNJqUh/qAu+KXcAIf0H2YEzL4Gsz2w
	ZJyvLsxQ3KQS54I/ms5/KuBQ2UZA6CbFwWwPOUC4bDPTTVmhMC6LcgIVvPKWBWvP
	ajsEi1HqAvip1hO4+GdW+3D6p6++ty4DB6LOp75tzoua32AYavGACH+WJXbUcZi2
	SorRBeMzFMqeFCDZgPf1HIuMOiuegg+wDOZ0b8LAAHCdGy+j8TpDXjz9nckueZCb
	OXSZUg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjpara7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mediatek@lists.infradead.org>; Fri, 18 Dec 2026 16:00:26 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f2c0e6653so397245785a.1
        for <linux-mediatek@lists.infradead.org>; Fri, 18 Dec 2026 08:00:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797609625; cv=none;
        d=google.com; s=arc-20260327;
        b=g3ucPa09YRPmPIHbl3qTg80HaIue7qfLDh3bye90D+jVEdO37+BKeUMo2qIvVzAoYf
         0MkdAnRdtHyYxBYXpw/wXFHaOivZaMlLGZCoMlic2OS6kPVyR9dvFAiCxy9OIHblDYAG
         CWS92PeKEmuRVSVKosbFmvl2+C6/On3lDUKu8jf73pYJgeHSiU7RAF1rfpnIym0Yjrbk
         8E/ejys0I9AgfEqIONMTW+sdtM/yt/xwtvW7mCyI9BAyS+kWH5DrmHSQk1zmiyzCZtUK
         6XqmyMc6trWjpt3DVqDC13rQEVQWQ5WZLsAB9qLWlaZSR+g1cwuh8kF+NT0YFK6pn0QZ
         ez7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FQkwr+nza0yN1JlOMk5zBNEHDcLzFFO8+kbwtGFkOx8=;
        fh=VT8pF1Alk+Fha5vX+qMVygq5HuBcKQ5gjNI8Qrrtb48=;
        b=EvbbyoTjIzF/mLE6ZKhNvlDUen/PXL3g7QDZO7rkwV4JbN/+ksqgytKp9TzrIpG/0I
         SdeSwmc9ULA3I9OCHj+qy3wgAjMJGFYE9i4CjsWvoWgnwKBfxaeep9N2pE1e/aLdwL7C
         zjyk3mcw9qvCrXLD4treQSCxI7g7IxyhdMv7htrTWsSofNkK6w06xd/I8NB/c1kClI5j
         a0IMdM6CZZ8Vw4EBRZPmqmj0eVPCq6m3B9Uea6Ery+gAvblT5OoH/OAfGiW93a/Y5Fk/
         2G64IoZ7zZxl16j4QDBY9LzZTymeuqsOuhygIwWZO6iCuwsTmPoEjOK5uqlN6J1H29z1
         lwVg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797609625; x=1798214425; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FQkwr+nza0yN1JlOMk5zBNEHDcLzFFO8+kbwtGFkOx8=;
        b=YzHCHi+56tsZn7riar0On9mU8WeXZu5YAcWtGp1IM15b+sI8Yi/DOsOtkN55fKyTvA
         9bWeyiL9PXZ4DIkBgtZnzBCI0aGoMk4LkKtLBFshcQKL0on+WgIw/e9XRWyvFaBQSuM/
         W4Q13dK8F/FuQlcvcC0BsuCW3Vx5CTkMFECbVIReBkicq1yRTDQttOBBEtIYpYNHHp3H
         A7ynIRHdVMv8UcwVOzvaxOQbCB6HOexK47gvaOfT4OevPQC+2GOuoeae4Aq32VzRoopC
         EQKAeBv4qNrCpyharbUyVYS9Ua3g9FHykFyTdzcfh63enrlt/hKL/lLYtO5Hpq4GJP/5
         0vBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797609625; x=1798214425;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FQkwr+nza0yN1JlOMk5zBNEHDcLzFFO8+kbwtGFkOx8=;
        b=rp2WTITNWz1ooKemn43Tq4JkpkV+TJgHJHUQCILdgR13rj2byjc80z2CrWrskpbC9t
         Z6GZj2Rs+87ZE7uJ8ZVO85RXPcQbHSIJ7BghJNfd7iGfnkhKhL7DzxTFSqbWMeHZATo8
         Jv6Wr74EyDmoA24EYK3Qhe5a22N+LigDtzRCy5x3Sb2Zy1uxgeDqH5SxroVDLMm8vTiG
         Az9ZPdGlrYnK0sMTQVCHCspd2aSss4WqMafyIvD20JfDhBImDnpySrSLp4lfyloiwIOC
         cMnjkJkVJcUf2E1Mdu7Dv7cPHIwXlrb3qUkQv+PHLbphNCPAbmzrSp3tBbK7qJPXGXOk
         Lxzw==
X-Forwarded-Encrypted: i=1; AL+hErF76YzMczrTF6xLWJfT7TI+JyiuuHNx6bTAEboYdXE5gAqi6jxKDPN6Unj3MpVVkaZht1i2Tt+QuONefNxrWA==@lists.infradead.org
X-Gm-Message-State: AB4q+uHoGC35TGoEf00kGAsibIOZZETSF8vhk++hlSz69C/RsOv+PBcm
	ZGvSFsCPW2hHr7Wz35kvofJkROpeK1Gvqh/k6eN3l4fe5mXgh3Oa7013gkjTjgk4Pc+rDYnzBSx
	390WC1w1Uc4MwCS7oDHNR3tpSQLLgovo4yj93yvftfKr4ZBIyAE+cDMenmUO20dR9oI1GD34cbJ
	G+fgPxm3lWNW+vwmEDN+GKzy2eYcdU1ZLCMhdMnT7A9pMcvceS0Y/xm/e9Lmnim6g=
X-Gm-Gg: AZFdTZdBScgrsNZ3TNEkJ1vVD7HajBQP2MImDQyUFnjAULLR7epJmB+BcDiea9lwh7f
	XSFeE9x3bt6+vmPSIIh/I7pl24yjpiCeVt0VoW75HZKdREzHThUUU/MbmEU7kXiEk5HK9I7tMm4
	0noOdnZkB/i55SxMG0Kucp0cPG4Tg8oK+yvU7ZCOf4K8oJ+gsPseJW6CfTFOvv41YBJrUGynggy
	ebjFfPf0YyEj0Z5IBNbkp8DJOFGZx76wllNli2i7UE6oYK8YPBt2Vqr68NqzfJLqcgrh7oM06qN
	ly0ts7iOyzK9wuljFppxzSmmRV5WfBbwhNbn6co=
X-Received: by 2002:a05:620a:294c:b0:949:6d95:f63c with SMTP id af79cd13be357-94f12e8ed94mr1022363285a.56.1797609625078;
        Fri, 18 Dec 2026 08:00:25 -0800 (PST)
X-Received: by 2002:a05:620a:294c:b0:949:6d95:f63c with SMTP id
 af79cd13be357-94f12e8ed94mr1022350785a.56.1797609624413; Fri, 18 Dec 2026
 08:00:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209-t9xx_driver_v1-v15-0-14d1ca382e75@compal.com>
 <20261209-t9xx_driver_v1-v15-3-14d1ca382e75@compal.com> <CAFEp6-0_k21HmvWbGbLCGh6+RfyHb-MuzHf=2P7Ns_X-v-dA6g@mail.gmail.com>
 <90b01206d7754a3aa45c1978cbb45f8c@compal.com>
In-Reply-To: <90b01206d7754a3aa45c1978cbb45f8c@compal.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 17:00:13 +0100
X-Gm-Features: Aa3M54qH8fVtYXIo2-0QgjZGEPcmJHI2BA6a4qrM2UrNv-ExNXYeXIOdCG3OgD8
Message-ID: <CAFEp6-0whC3MU_c2bFLDrBnU_MgRbQNYMBsscT7VpeW+SbGSnw@mail.gmail.com>
Subject: Re: [PATCH net-next v15 3/6] net: wwan: t9xx: Add control DMA interface
To: "Wu. JackBB (GSM)" <JackBB_Wu@compal.com>
Cc: Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Wen-Zhi Huang <wen-zhi.huang@mediatek.com>,
        Shi-Wei Yeh <shi-wei.yeh@mediatek.com>,
        Minano Tseng <Minano.tseng@mediatek.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        "Yu. Robert (GSM)" <robert_yu@compal.com>,
        "Chang. Jeff (GSM)" <Jeff_Chang@compal.com>,
        Eric Dumazet <edumazet@kernel.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
        "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
        "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
        "linux-mediatek@lists.infradead.org" <linux-mediatek@lists.infradead.org>,
        "linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MyBTYWx0ZWRfX4Y8w+PtGdBpB
 6z4tVkIlkJ9gnH/DXL5q/Hw0ooozOnEYMIPkhp4MEmA6hQo8vOUdQNmW9BGoWoR0wcIc2zt4pET
 Txnd+wcpqHu6cPCUOqgEUKUzQVJCuOM=
X-Proofpoint-GUID: ZF74w3jFl3XETOGIEUYplbLmFwPzaKB2
X-Proofpoint-ORIG-GUID: ZF74w3jFl3XETOGIEUYplbLmFwPzaKB2
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b25589a cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=3D83DlupAAAA:8 a=EUspDBNiAAAA:8
 a=BNOLbXI2znTtrP9slawA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
 a=LLo2LcjZcqwTTUQ_I4Ao:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MyBTYWx0ZWRfXzo3dFKYP9c97
 /BJor/YwLXdqZc8h/t8tDPHko1ijpFJzaSEM9Il4et4C/svIgKkxE/sU6t/vDxmSuy7F/rFpXEI
 9syEbjZOL6zuXL1V35oMfMsCZLL2phpREe8WZHR+X7KJ9DDqx43LY4jfuDAt7hL0e5XuWVPfqMB
 GVy6rKaOJRx9TBGMvspmlZMib5CENwRMVZKdG904rt8k7bEv8DPGUErzc/zOHvi9OdWsn52icyC
 HkCS5HSyGWr0CX3coGMHjcQ4zrfZMXpNTElm7/1O2+T/4IKWt3u0kRrosd/Fjww253yWZqcf5Vb
 MfwlOFmCzR/5VV0ouaQadqy8fGFiBfRj6nTBrV6N0Ar0h193uueZUQfmoHX4K+SM3ohvPtwIh2Y
 CGxR3/ACCGOQzRrR70zvazqPtwpEReOwg42Tit5V/VD4SrrYfdCNagJN9/ZXwWtW6l8IShAwu1y
 B8LQ4N3dcuKu2ZSeczQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180063
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_080027_782379_BC3C7FC5 
X-CRM114-Status: GOOD (  21.37  )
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 2:43=E2=80=AFAM Wu. JackBB (GSM) <JackBB_Wu@compal.=
com> wrote:
>
> On Tue, Dec 15, 2026 at 8:20 PM Loic Poulain <loic.poulain@oss.qualcomm.c=
om> wrote:
> > Took me some time to review this, and overall it looks good. One thing
> > I'm not entirely sure about is the need for the intermediate
> > cldma_hw_regs table to store the register offsets, but maybe you
> > expect some hw variation at some point.
> >
> > Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
>
> Thanks a lot for taking the time to review this.
>
> You are right that the table is not strictly needed today: only one
> chip is supported, so there is only one set of offsets. It comes from an
> earlier design that was meant to cover more than one chip.
>
> I would prefer to keep it for now. It does not change how the driver
> behaves, and it keeps the offsets in one place should a variant with a
> different layout come up. But if you would rather see it removed, please
> let me know and I will do that in the follow-up series.

You can keep it as is.

Regards,
Loic

