Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35FC2606A32D
	for <linux-mediatek@archiver.kernel.org>; Tue, 15 Dec 2026 15:17:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WO/UPjFc;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D0P/1E5g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EJ29G7n+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LR0FlT0/shDA3ex4T8JsvUepHEPwiw6mF62Kb99HyPo=; b=WO/UPjFcgWurPS
	LzVYsXPtSPfoudLBrRCxla3bL1VTH2OZ10cuqUKGIg7l6pECZ4iVYTnwCXo8gYcB+UvHYVhGi09xi
	fWR1B1ktHnTYKty+A6S7YgeArVJnCEeNc3j21srmUqj5sHzFKqPOi9GaxFmuoD0xcT43C7w+7kj71
	kwqM2sld15QPItDBCXMEKDZ9C2pk9fn4e9iliaoV8/nsI13DsczjCAEclnVzf53faGzryUiwODKiw
	R+NT0gCHFeTqg247ZfYVAs76F+4agfQBRaJwJ/NjDhe87+jN4jBOqVtpWdRzJIg4FMpqHmvErn5Dj
	Y121LXfIAOlybJhwi/mw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUHF-0000000AzUV-3dLW;
	Tue, 15 Dec 2026 15:17:17 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUH8-0000000AzS8-2WhW
	for linux-mediatek@lists.infradead.org;
	Tue, 15 Dec 2026 15:17:16 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFE3ikb2187581
	for <linux-mediatek@lists.infradead.org>; Tue, 15 Dec 2026 15:17:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LR0FlT0/shDA3ex4T8JsvUepHEPwiw6mF62Kb99HyPo=; b=D0P/1E5gj3dR2lMd
	HwkRN///MMDohGKV/gMCJBUQ8artPU1/oWmfpVWmwAtDgu2NAsMH6MrOoSjVFUNo
	No5ljeaZ0wATJWzYQfK89KmBSUZ6IU0JYuQvJI1HjmSzfaEa2RtBNuAHt0dOW83K
	rY49cEQfDv94rtXlQ/25cUEAATAXck+Ghghv7AxQjfCrE6iXgJK2nybYjemXs453
	8fmYzj/Ip7ki1JboQUbRvNuEK5oenLtxd7957aUyF5L5Ho1qE+TUB/Sul81QR5qo
	znWfTpawmSg9f0Qjp5GYOJ1DdAs8NkwwFBcr/nVosUJB9L7+u+7Rz/skIyjtanxt
	ITx1Sg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk6yy8are-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mediatek@lists.infradead.org>; Tue, 15 Dec 2026 15:17:09 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f08491d837so7254305ad.0
        for <linux-mediatek@lists.infradead.org>; Tue, 15 Dec 2026 07:17:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797347829; cv=none;
        d=google.com; s=arc-20260327;
        b=r4Gu+IiMjlYAQw7M7dURrDqTiNQmzFeh9egyZPQ2s0BdN2KbZ585NahJZEf+6hxplX
         wQls4kst/4x5E/ajXoByfPgRG86/S+84tX8NSpf8xfiiqQb3H5z5bOBOJsz372rOEDuT
         irjYlUPhTEvs4brzDwURf1TVADff4JUt44rW6bWfHHJuF2XUVlk1GHfStemg3fnApn9l
         7a/cce7PMAmU8iM4fYz6s41jmXisF6az9JchZ1CjHHHZyjC0NmMsBKE3a1Fn5gJazpJt
         5noHy4pGgzPY8FgYqHXvPo01WFeksFsvf5CArZeKcGKWvq5xdvt1lxR8iTPIEhtHtCPj
         hpyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LR0FlT0/shDA3ex4T8JsvUepHEPwiw6mF62Kb99HyPo=;
        fh=ynP6YFGYImjAcWRw4hT/RVtvXjuQmMKzpMLikZL6ySI=;
        b=YJjt8ABET3Vmqm3iqzL/rEqBJ3yHocbOeOhBPue1uF9pHWfrAY2rPWxuFqe1RQbBz9
         QxpGsJLmGc7xZdoSTEQtiHWhYxV0fFTnhHsAoMWVkAN07j6+PPjaeB/B19Pwsz2Bamwd
         xMdeCcW4XVos+A9RM9gRhnVUGEDDaddWq38R1+hwqAkNINU6vf6FLgcGlDQjmuvC7f88
         0iHzvd6SdOJX6mSyuVE48epdRHGtyAeluwlXtQLWu2ahwon34A7nzawIyDZ8+04tYx6W
         GGhj5Go75W+LrKsZ1yzwGugwpt1nle7u3p1CaaQiyfzh3LsD8E/FItnlfDj9hX4cEEN1
         amGg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347829; x=1797952629; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LR0FlT0/shDA3ex4T8JsvUepHEPwiw6mF62Kb99HyPo=;
        b=EJ29G7n+LfAhXBGN3vmY0ioxyVL7ZWfWO7d3UL1ATHdF8OcJsvh1K6oL86L0dLOA5y
         zM8IR3WW68KNPe+lnSG1D9gkPihDjbM5mNSs5myY0u8/rzBA0sfAWhV/CNhr67KTJ1n6
         q1D1s7imhRdaafKdv0zshODfksGInOwHsiyv+7u/3QbakZMeXFJ1EAFzk2aycOPSp1dP
         BY53i5pPYEM8erRluq3kLd0f/MM1oHumqvik8A5EDBfnkS3BzUk6+gx9wLn3T5DjgKlE
         74ofChWkduv9fyajsrOhYB6JM9U6x7Kg/S1J1SZky/ccwWE6OCvmFbF1J5UlxNP0moqD
         0LHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347829; x=1797952629;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LR0FlT0/shDA3ex4T8JsvUepHEPwiw6mF62Kb99HyPo=;
        b=KIKFAwMCzpoRFklPDIAVH+54XOa83umHw2nA6aLbWe5IaV6iOGRWQWMvMptaAwFTBr
         CfsGzK0Ewhz1e32zdSnTOrCEDTIQyDQpMCgiSAnMkhRYPvHGkIxYTuRGliQ9BV+d/HQC
         QSCSzSAHunJgSFyy6oMZtqbdZtZRvXipqZDv7YECM7HoLTuykD+HT7IxlVZS8tTzi//g
         mdt+AB/j5/maGjmjE7oHTx9P0KKNXIRwA6PEnmq6FHXES8Sa1E28wMEkfymE1C8S3s9X
         pG5hGAd/InhvglORYRQ/10Uh34zzYUt9nPlwGvC5A7FYpMsLQ+xSH8U17e8aNBphCim6
         CSFA==
X-Forwarded-Encrypted: i=1; AL+hErGPBSPBEHK4YQfidCDJ47Dv3EP054hIO9UJxGtJ8b926KR/LF5F+bzXwjBcVItBfXyFwMvKJkpwu94nKElgqA==@lists.infradead.org
X-Gm-Message-State: AB4q+uGkrNcfzGQdZWrDsxtkv6j6E6yY7Wjw11LWOgvDD7jaShiwvWbt
	45oLSanLH3CXDw1JtS6Aem3wqBAr7b704KiCVERqv3+8vMtt9rjK0gVT8Vyli7cPuFFbsrhWZuf
	Em+boLZGPZvXJW7x2F/CKPS+THBluA+mc6BPiC3CATyTRTjoMBzeXFaqhau25H9nhsQQjAgjrAf
	/64osWkof6ETte7Y4dtf6MFkRRDecNkTMBVTKut4HDzOZminmWEw==
X-Gm-Gg: AZFdTZca2lPJbpu00JhK8nlGoQ9uzLMwoU4qFDv5UmLOJ2XEcaKM0t678cIuQCqIEvN
	VavAbxP1Z7GduHFsMCdGXFYywa+NheWh0HH1igMaizUftpwD6f7JlumQ1iyrrpE9nqCK4NGcaQW
	eorz4EqAMRcprSW8/6M82pVwqe0vWhxHy3nxRLFADy/sX5j4ZxGmp+8TXDiXqLGusWZRtP
X-Received: by 2002:a17:902:ef10:b0:2f4:9845:e46c with SMTP id d9443c01a7336-2f5047be3c2mr22751895ad.65.1797347828628;
        Tue, 15 Dec 2026 07:17:08 -0800 (PST)
X-Received: by 2002:a17:902:ef10:b0:2f4:9845:e46c with SMTP id
 d9443c01a7336-2f5047be3c2mr22751445ad.65.1797347828097; Tue, 15 Dec 2026
 07:17:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202-mt6797-msdc-support-v1-0-1e78263a95c2@protonmail.ch>
In-Reply-To: <20261202-mt6797-msdc-support-v1-0-1e78263a95c2@protonmail.ch>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:16:56 +0100
X-Gm-Features: Aa3M54qJQY4-V-9ogbUj8gtvjdWeFY_KmeJHhV9XD77HtWen5QJwAG8ug0A7Ujs
Message-ID: <CAPx+jO9nLgKLHgE63-XZS6xCT5iBCGnC7v2Zw-6km2NY-s__ow@mail.gmail.com>
Subject: Re: [PATCH 0/2] mmc: mtk-sd: Add support for MSDC on MT6797 SoC
To: bengris32@protonmail.ch
Cc: Chaotian Jing <chaotian.jing@mediatek.com>, Ulf Hansson <ulfh@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Wenbin Mei <wenbin.mei@mediatek.com>, linux-mmc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=JJWuIMKb c=1 sm=1 tr=0 ts=6b2159f5 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8 a=zrwDylcZ_elSdy0zgZcA:9
 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: RaFfwtaoITbRs42h071ohareBfIEAf8i
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX+qQfCVA8jiBk
 dNqbfQJsPjyB4eLkzi69Dw4RcJb+OoINy95JXCuEW469bA565jZA8pqG7vcqQkNZoWLT8GWBAxd
 XgbVbUwsnaJIJ/+gyEEblKnXIftjVPhmql5c4Qr6UH4UJNStqxx6LGXNhyrDiQSZOE30or782/D
 AlFEByj0qXUs4AZSz8B+gcGkrsEHZymE1O+02954zxPBLfZ1W4pPnjFaD28jojBhC4tR5F6mki4
 xOg2lq/XG7GEkrClvUYoAVkIJM2+pNtNiowj4E9jVPsLSOCIRLj4+e2w7VhrbB+w9+bf99/8OjB
 7yzWsdJ5EES2yPPvBtNsk5cSDYZ4RktjKDd9KiRUqZ/XaewevHjD4hcnI8Bqfq61XGRUtRJ75dA
 VApRkvGFpMnK0n+qVtrG/ETv3G31f27t/bFaNmcUNq/C+dYksZA1yUchDGTyXGP5ixifZ0nmRXc
 1GMtWlYXVZ2GBpWvJng==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX7RqLj2HHSoD9
 bB7QAxZeApkcp4hB3ltoDXbA6jDgWZnY+zYHLN8WVXFdjTSFFqaCtt7q5R6S2JOSKIzDzn+ZgcK
 8xwSJFQuNAIMekGvtz78rjVtPEEk3Y8=
X-Proofpoint-GUID: RaFfwtaoITbRs42h071ohareBfIEAf8i
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 suspectscore=0 phishscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150060
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_071714_268156_A3D712EA 
X-CRM114-Status: GOOD (  17.80  )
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
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 8:13=E2=80=AFPM Ben Grisdale via B4 Relay
<devnull+bengris32.protonmail.ch@kernel.org> wrote:
>
> This patch series introduces required device tree compatible string
> and platform data to support MSDC on the MT6797 SoC.
>
> The associated device tree updates (adding MSDC nodes) will be submitted
> in a later series that includes many fixups for the existing MT6797 devic=
e
> tree.
>
> This series has been tested on a 96boards Helio X20 development board.
>
> Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
> ---
> Ben Grisdale (2):
>       dt-bindings: mmc: mtk-sd: Add MT6797 compatible
>       mmc: mtk-sd: Add support for MT6797
>
>  Documentation/devicetree/bindings/mmc/mtk-sd.yaml |  2 ++
>  drivers/mmc/host/mtk-sd.c                         | 14 ++++++++++++++
>  2 files changed, 16 insertions(+)
> ---
> base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
> change-id: 20261202-mt6797-msdc-support-088b9b4c18d2
>
> Best regards,
> --
> Ben Grisdale <bengris32@protonmail.ch>
>
>

Applied for next, thanks!

Kind regards
Uffe

