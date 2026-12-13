Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B770E606A327
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 14:07:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lE2cf1qN;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ltxGTByp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=u5qk7G6gupFSmk2rKgUhRKFx1Rd0Iohlf3xtEcUe+4s=; b=lE2cf1qNwmpZJo
	eYDl6mD9cJtK7cNPt6oHU3PLKYD0zgGfXgohl7rlyDuVMxk77QXPkuPfVTMRYAXcMtCK3aBmLo8AK
	FvqjN+MpJiLwWtpprdnVZXvu05vjXGNo0uZfOoBnLYo8vSDksDmWAAp0hZNxV6NA+QRhk0ALf+fSn
	KM+o3Eo4UFnn1w+rrhFTD35UpgRSOYKdaU5BSrz4UWjeD1jVCYG+ewjh0lTKf2Xw7BlbOwXDXswtF
	PXKtr2DFCCEspMFbXqNdfpeEwM8lvO7EJ3lH1PVLCagR3qMNCDMF+ZiJYYBwXfNc/HXo21zr1Naol
	aXzEacwlXf3hqfuOCAGA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xckEr-0000000549g-1apf;
	Sun, 13 Dec 2026 14:07:45 +0000
Received: from mail-pj1-x1032.google.com ([2607:f8b0:4864:20::1032])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xckEn-0000000548R-0GkG
	for linux-mediatek@lists.infradead.org;
	Sun, 13 Dec 2026 14:07:43 +0000
Received: by mail-pj1-x1032.google.com with SMTP id 98e67ed59e1d1-3b439e37813so1336394a91.3
        for <linux-mediatek@lists.infradead.org>; Sun, 13 Dec 2026 06:07:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797170860; x=1797775660; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u5qk7G6gupFSmk2rKgUhRKFx1Rd0Iohlf3xtEcUe+4s=;
        b=ltxGTByplfqQl0r46+KNOtw/Z6ZiT2L06xjWDGc8SL06e+W+6jYmB+ONJk5ThM/Zlb
         HXDerfqboQNHoSsO1If6PheSCqIDH36WwpeUB/SAX9skYlBBAfX9LzdCc5XaE9PNkwBv
         Db3yIPeQ2WdeiLtcJ2qV5beuPnlAHpwB2lLXJPywxSQFhmYvOiYjEMVmFJxB8/3/8Zov
         QY58TVk0ictHEZ2WTDAVKV2nanb1rMBa/WItiN7/582+Y78oOt1+Wc36MmB2rvvIv8T9
         6Y/0s14fOadUBadBp7XRKz6bfMgkGQgyOKqvk9KKAw3fkx60z5nsJm1WUARHnGYusqHr
         J6kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797170860; x=1797775660;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=u5qk7G6gupFSmk2rKgUhRKFx1Rd0Iohlf3xtEcUe+4s=;
        b=HyCPw81XEeF9O6P7nmlIns7mTylBmW7ChfSSIY8fmvLvom+mfRv+GE/2+kv3xxwVF/
         9MigNnMW0IyqiWkoczRQPyNDLNUw/ta5PoYb25LzJeEtgg4XljDFKV+g8JQLIounbjgO
         sUqJYuRRVbj16J/Qi5elXzrIBqo6/hHo5hbTnJnDebJy9DX9OMjE9Clbi8hE8fZpSeRk
         dwGvZRBwsiC3ImnMOhW/avIJ6u+7O5jXDq66uRbDy1YPn0nsMEtQQsPOa3+425vHro1S
         f6wTsU9YZzKnt5YA0wR6LG4Dj/g3Ns43AAd2kaumn8oQBdDrpn4RFbXTcFRTNQ5fUo0Y
         /BoA==
X-Forwarded-Encrypted: i=1; AL+hErGMIzo2IdIryHPAyPLOk+FfKBoBV3aMn2vnNEi91E8QX6JYHtSbksSedx/C2R9a7Ofj7Jn3AHRq3Ysr1db0GQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGthYN6Nk+v7X3K27tYLyu9tyHyKOCMEsAJ5D9FrvDTJp2Fg6Me
	ks2SNOL663o2gLEWWNeBmFMbe0Es4Xf8ujIukpWz1pMvx58LTJQoFFqt
X-Gm-Gg: AZFdTZf9SxLqySRF2v0STjvbnwWnrBc6dXCjMOu9XG6wNnNuyvcPLCyz6cS3rGf7lOV
	jikxd6hmJDZF7LpbKmrUk3GEY9Se3S4vHc1soO1SOWEE/nJ5GiJf8s2dOQ6EYX/MYi3IPnAvudn
	/Q+Xlf9cHWSbkdwYB7EFxCwsykQqbSCTWCXoBWBqQ2NFQNK3V81kxQGRipvXFlL30JY+bS/Dcy9
	oTwRCn8O/uarFT3+Koiapr8mS5lxJRVU/+njKG2BvtUmgajcviMLbrJ6qvN/7LMIpOYJeYM3Bcp
	p9xER++oZQW/2KWqoDOZUt1GC1jXXbILYwZ1yLVcB+rPgl4pCpw7jynoARxpSSdDOC76en27PLr
	dFH8j56uExk7DfSaiNuF0JUANJ41jFyBuIrm8ItjhUOZVbHCyAgOoZmqVwM0bMs07L4hFCRrNqN
	KY+ON8zqKq/Lz2rfy1Y54EkmwTYDIOQqTYr0Gbk08XtObQ4Xr1cJP3ck/FgKuAz7JuKayb8EO2V
	7n4asC+r/sdyKMAY3ANhw38C9G9g/0S4sVfMzzLi5MgJT0CjGFlBoNTL7dfRGndT0ve8/lOP/pF
	RaoclqYoFQvFjt8r9H+U0AeeKx4jy6sZc1ZppJ0j+uQFHpP7en1Iw+vDiIjNsl3XG/woUo3R9/X
	tvA==
X-Received: by 2002:a17:90b:4d01:b0:3ac:adce:60ad with SMTP id 98e67ed59e1d1-3b8e0647c76mr2960541a91.22.1797170860144;
        Sun, 13 Dec 2026 06:07:40 -0800 (PST)
Received: from 192.168.0.11 ([2001:e68:5474:eac4:d039:4f6f:f988:cf5a])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8c6ce177esm11120100a91.13.2026.12.13.06.07.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 06:07:38 -0800 (PST)
From: Dracen W <dracen1111@gmail.com>
To: Ilia Snezhkov <iasnezhkov@gmail.com>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-input@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Dracen W <dracen1111@gmail.com>
Subject: Re: [PATCH 1/2] Input: mtk-pmic-keys - fix MT6358 long-press reset bits
Date: Sun, 13 Dec 2026 22:06:51 +0800
Message-ID: <20261213140651.20702-1-dracen1111@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261126000706.15649-2-iasnezhkov@gmail.com>
References: <20261126000706.15649-2-iasnezhkov@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_060741_099322_DC3DF91B 
X-CRM114-Status: UNSURE (   4.69  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ilia,

Compile-tested and verified on real MT6768 + MT6358 hardware (Xiaomi Redmi
Note 9 / merlin) running mainline Linux with mediatek,long-press-mode = <1>
and power-off-time-sec = <0>: holding Power reliably triggers a hardware
reset across cold reboots.

Tested-by: Dracen W <dracen1111@gmail.com>

